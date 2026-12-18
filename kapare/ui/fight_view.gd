extends Control
## Stridsskärmen i gråbox.
##
## Hela skärmen ritas om från combat.s efter varje drag. Allt styrs med tryck:
## välj ett kort i handen och tryck sedan på en plats eller ett mål, eller välj
## en egen enhet och tryck på en fiende, på ledaren eller på en tom grannplats.

signal finished(result: String, hero_hp: int, captured_ids: Array)

const Combat = preload("res://core/combat.gd")
const CardDb = preload("res://core/cards.gd")
const Kit = preload("res://ui/kit.gd")

const SIDE_MARGIN := 8

var c: Combat
var fight_name := ""
var gold := 0
var sel_hand := -1
var sel_unit := -1
var message := ""
var message_error := false
var shown_from := 0
var log_open := false


func begin(encounter: Dictionary, deck: Array, hero_hp: int, hero_max: int,
		fight_seed: int, opts: Dictionary, gold_now: int) -> void:
	c = Combat.new()
	c.setup(encounter, deck, hero_hp, hero_max, fight_seed, opts)
	c.start()
	fight_name = encounter.get("name", "Strid")
	gold = gold_now
	shown_from = 0
	_refresh()


# --------------------------------------------------------------------------
# Uppbyggnad
# --------------------------------------------------------------------------

func _refresh() -> void:
	for ch in get_children():
		remove_child(ch)
		ch.queue_free()
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var insets := Kit.safe_insets(get_viewport())
	margin.add_theme_constant_override("margin_left", SIDE_MARGIN)
	margin.add_theme_constant_override("margin_right", SIDE_MARGIN)
	margin.add_theme_constant_override("margin_top", SIDE_MARGIN + insets.x)
	margin.add_theme_constant_override("margin_bottom", SIDE_MARGIN + insets.y)
	add_child(margin)
	var col := Kit.vbox(6)
	margin.add_child(col)
	col.add_child(_top_bar())
	col.add_child(_queue_row())
	col.add_child(_leader_row())
	col.add_child(_board_row("e"))
	col.add_child(_intent_row())
	col.add_child(_board_row("p"))
	col.add_child(_hero_bar())
	col.add_child(_info_box())
	col.add_child(_hand_row())
	if log_open:
		add_child(_log_overlay())
	elif c.s.result != "":
		add_child(_result_overlay())


func _top_bar() -> Control:
	var row := Kit.hbox(8)
	row.add_child(Kit.label("Tur %d" % c.s.turn, 14, Kit.TEXT))
	var name_l := Kit.label(fight_name, 14, Kit.MUTED, HORIZONTAL_ALIGNMENT_CENTER)
	name_l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(name_l)
	row.add_child(Kit.label("%d dukater" % gold, 14, Kit.GOLD))
	row.add_child(Kit.button("Logg", _open_log, 12))
	return row


func _queue_row() -> Control:
	var col := Kit.vbox(3)
	var head := Kit.hbox(6)
	head.add_child(Kit.label("Fiendens kö", 12, Kit.MUTED))
	head.add_child(Kit.spacer())
	head.add_child(Kit.label("%d kvar · spelar %d per tur" % [c.s.queue.size(), c.s.per_turn], 11, Kit.FAINT))
	col.add_child(head)
	var row := Kit.hbox(6)
	var vis := c.visible_queue()
	if vis.is_empty():
		var p := Kit.panel(Kit.EMPTY_BG, Color.TRANSPARENT, 0, 6, 6)
		p.custom_minimum_size.y = 84
		p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var l := Kit.label("Kön är tom.", 13, Kit.FAINT, HORIZONTAL_ALIGNMENT_CENTER)
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		p.add_child(l)
		row.add_child(p)
	for i in vis.size():
		row.add_child(_queue_card(i, vis[i]))
	row.add_child(_kapa_box())
	col.add_child(row)
	return col


func _queue_card(i: int, inst: Dictionary) -> Control:
	var d := CardDb.get_def(inst.id)
	var kws := CardDb.keywords(inst.id)
	var front := i == 0
	var p := Kit.tappable(Kit.CARD_BG, Kit.GOLD if front else Kit.CARD_EDGE, 2 if front else 1,
			_tap_queue.bind(i), 6, 5)
	p.custom_minimum_size = Vector2(0, 84)
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var col := Kit.vbox(1)
	col.add_child(Kit.label("Främst" if front else "Sedan", 9, Kit.GOLD if front else Kit.FAINT))
	col.add_child(Kit.label(d.name, 12, Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	if d.type == "unit":
		col.add_child(Kit.label("%d/%d · fil %d" % [d.attack, d.health, inst.get("lane", 0) + 1], 11, Kit.MUTED))
	else:
		col.add_child(Kit.label("Order", 11, Kit.MUTED))
	var tags := []
	if "last" in kws:
		tags.append("Låst")
	if "tung" in kws:
		tags.append("Tung")
	if not tags.is_empty():
		col.add_child(Kit.label(" · ".join(tags), 10, Kit.RED if "last" in kws else Kit.GOLD))
	p.add_child(col)
	return p


func _kapa_box() -> Control:
	var ok := c.kapa_block_reason(0) == ""
	var cost := c.kapa_cost(0)
	var p := Kit.tappable(Color(0.32, 0.25, 0.12) if ok else Kit.EMPTY_BG,
			Kit.GOLD if ok else Kit.PANEL_EDGE, 2 if ok else 1, _tap_kapa, 6, 5)
	p.custom_minimum_size = Vector2(66, 84)
	var col := Kit.vbox(2)
	col.alignment = BoxContainer.ALIGNMENT_CENTER
	col.add_child(Kit.label("Kapa", 17, Kit.GOLD if ok else Kit.FAINT, HORIZONTAL_ALIGNMENT_CENTER))
	var sub := "%d mana" % cost
	if c.s.kapa_used:
		sub = "Använd"
	elif cost < 0:
		sub = "Tom kö"
	elif cost == 0:
		sub = "Gratis"
	col.add_child(Kit.label(sub, 12, Kit.TEXT if ok else Kit.FAINT, HORIZONTAL_ALIGNMENT_CENTER))
	p.add_child(col)
	return p


func _leader_row() -> Control:
	var leader: Dictionary = c.s.leader
	var target := sel_unit >= 0 and _unit_ready(sel_unit) and c.leader_reachable(sel_unit)
	var p := Kit.tappable(Kit.ENEMY_BG, Kit.HILITE if target else Kit.ENEMY_EDGE,
			3 if target else 1, _tap_leader, 8, 8)
	var col := Kit.vbox(5)
	var row := Kit.hbox(8)
	var left := Kit.vbox(0)
	left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var title: String = leader.name
	if c.s.boss_phase == 2:
		title += " · fas 2"
	left.add_child(Kit.label(title, 16, Kit.TEXT))
	var sub := c.ability_text()
	if c.s.phase2_at > 0 and c.s.boss_phase == 1:
		sub += " · fas 2 vid %d liv" % c.s.phase2_at
	left.add_child(Kit.label(sub if sub != "" else "Ledare", 11, Kit.MUTED))
	row.add_child(left)
	row.add_child(Kit.label("%d/%d" % [maxi(0, leader.hp), leader.max_hp], 20, Kit.RED))
	col.add_child(row)
	col.add_child(Kit.bar(leader.hp, leader.max_hp, Kit.RED))
	p.add_child(col)
	return p


func _board_row(side: String) -> Control:
	var row := Kit.hbox(6)
	for lane in Combat.LANES:
		row.add_child(_slot(side, lane))
	return row


func _slot(side: String, lane: int) -> Control:
	var board: Array = c.s.pboard if side == "p" else c.s.eboard
	var u = board[lane]
	var marked: bool = side == "p" and lane in c.s.marks
	var bg := Kit.EMPTY_BG
	var edge := Kit.PANEL_EDGE.darkened(0.3)
	var width := 1
	if u != null and side == "e":
		bg = Kit.ENEMY_BG
		edge = Kit.ENEMY_EDGE
	elif u != null:
		bg = Kit.PLAYER_BG
		edge = Kit.GREEN if u.can_attack else Kit.PLAYER_EDGE
		width = 2 if u.can_attack else 1
	if u != null and u.shield:
		edge = Color(0.85, 0.93, 1.0)
		width = 2
	if marked:
		edge = Kit.LIGHT
		width = 2
	if (side == "p" and lane == sel_unit) or _slot_highlight(side, lane):
		edge = Kit.HILITE
		width = 3
	var on_tap := _tap_player_slot.bind(lane) if side == "p" else _tap_enemy_slot.bind(lane)
	var p := Kit.tappable(bg, edge, width, on_tap, 6, 5)
	p.custom_minimum_size = Vector2(0, 92)
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var col := Kit.vbox(1)
	if marked:
		col.add_child(Kit.label("Fyrljus -%d" % Combat.FYRLJUS_DAMAGE, 10, Kit.LIGHT, HORIZONTAL_ALIGNMENT_CENTER))
	if u == null:
		col.add_child(Kit.spacer())
		col.add_child(Kit.label("Fil %d" % (lane + 1), 11, Kit.FAINT, HORIZONTAL_ALIGNMENT_CENTER))
		col.add_child(Kit.spacer())
	else:
		col.add_child(Kit.label(CardDb.get_def(u.id).name, 11, Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER, true))
		var tags := []
		for kw in u.kw:
			if kw != "skold":
				tags.append(CardDb.KEYWORD_NAMES.get(kw, kw))
		if u.shield:
			tags.append("Sköld")
		if u.captured:
			tags.append("Byte")
		if not tags.is_empty():
			col.add_child(Kit.label(" · ".join(tags), 9, Kit.MUTED, HORIZONTAL_ALIGNMENT_CENTER, true))
		col.add_child(Kit.spacer())
		col.add_child(Kit.stats(c.unit_attack(side, lane), u.health, u.max_health, 16))
		if side == "p":
			col.add_child(Kit.label("Redo" if u.can_attack else "Väntar", 9,
					Kit.GREEN if u.can_attack else Kit.FAINT, HORIZONTAL_ALIGNMENT_CENTER))
	p.add_child(col)
	return p


## Fiendens avsikter: vart varje fiendeenhet slår nästa fiendetur.
func _intent_row() -> Control:
	var row := Kit.hbox(6)
	var by_lane := {}
	for it in c.intents():
		by_lane[it.from] = it
	for lane in Combat.LANES:
		var text := ""
		var color := Kit.FAINT
		if by_lane.has(lane):
			var it: Dictionary = by_lane[lane]
			if it.target < 0:
				text = "-%d hjälten" % it.dmg
				color = Kit.RED
			else:
				text = "-%d fil %d" % [it.dmg, it.target + 1]
				color = Kit.ATK
		var l := Kit.label(text, 12, color, HORIZONTAL_ALIGNMENT_CENTER)
		l.clip_text = true
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(l)
	return row


func _hero_bar() -> Control:
	var row := Kit.hbox(6)
	var hero := Kit.panel(Kit.PLAYER_BG, Kit.PLAYER_EDGE, 1, 6, 6)
	hero.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var hcol := Kit.vbox(3)
	hcol.add_child(Kit.label("Hjälten %d/%d" % [maxi(0, c.s.hero_hp), c.s.hero_max], 14, Kit.TEXT))
	hcol.add_child(Kit.bar(c.s.hero_hp, c.s.hero_max, Kit.GREEN, 5))
	hero.add_child(hcol)
	row.add_child(hero)
	var mana := Kit.panel(Color(0.13, 0.19, 0.27), Kit.BLUE.darkened(0.3), 1, 6, 6)
	var mcol := Kit.vbox(3)
	mcol.add_child(Kit.label("Mana %d/%d" % [c.s.mana, c.s.max_mana], 14, Kit.BLUE))
	var pips := Kit.hbox(3)
	for i in maxi(c.s.max_mana, c.s.mana):
		var pip := ColorRect.new()
		pip.custom_minimum_size = Vector2(8, 8)
		pip.color = Kit.BLUE if i < c.s.mana else Color(0.22, 0.26, 0.32)
		pip.mouse_filter = Control.MOUSE_FILTER_IGNORE
		pips.add_child(pip)
	mcol.add_child(pips)
	mana.add_child(mcol)
	row.add_child(mana)
	var undo_b := Kit.button("Ångra", _undo, 13)
	undo_b.disabled = not c.can_undo()
	row.add_child(undo_b)
	row.add_child(Kit.button("Avsluta\ntur", _end_turn, 13, true))
	return row


## Raden med det senaste som hänt, ett felmeddelande eller en ledtråd.
func _info_box() -> Control:
	var p := Kit.panel(Kit.PANEL, Kit.PANEL_EDGE, 1, 6, 8)
	p.size_flags_vertical = Control.SIZE_EXPAND_FILL
	p.custom_minimum_size.y = 60
	var sc := ScrollContainer.new()
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var bar := sc.get_v_scroll_bar()
	bar.changed.connect(func() -> void: sc.scroll_vertical = int(bar.max_value))
	var col := Kit.vbox(2)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if message != "":
		col.add_child(Kit.label(message, 13, Kit.RED if message_error else Kit.TEXT,
				HORIZONTAL_ALIGNMENT_LEFT, true))
	else:
		var lines: Array = c.events.slice(shown_from)
		if lines.is_empty():
			lines = ["Välj ett kort i handen eller en av dina enheter."]
		for line in lines:
			var head: bool = line.begins_with("—")
			col.add_child(Kit.label(line, 12, Kit.MUTED if head else Kit.TEXT,
					HORIZONTAL_ALIGNMENT_LEFT, true))
	sc.add_child(col)
	p.add_child(sc)
	return p


func _hand_row() -> Control:
	var col := Kit.vbox(3)
	var head := Kit.hbox(6)
	head.add_child(Kit.label("Hand %d/%d" % [c.s.hand.size(), Combat.HAND_LIMIT], 11, Kit.MUTED))
	head.add_child(Kit.spacer())
	head.add_child(Kit.label("Lek %d · slängda %d" % [c.s.deck.size(), c.s.discard.size()], 11, Kit.FAINT))
	col.add_child(head)
	# Upp till fyra kort i en rad; fler läggs i två rader så att namnen får plats.
	var n: int = c.s.hand.size()
	var cols := n if n <= 4 else 3
	var avail := get_viewport_rect().size.x - 2 * SIDE_MARGIN
	var w := floori(minf(100.0, (avail - 4.0 * (cols - 1)) / maxi(1, cols)))
	var h := 118 if n <= 4 else 84
	var center := CenterContainer.new()
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.custom_minimum_size.y = 118
	var grid := GridContainer.new()
	grid.columns = maxi(1, cols)
	grid.add_theme_constant_override("h_separation", 4)
	grid.add_theme_constant_override("v_separation", 4)
	grid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.add_child(grid)
	for i in n:
		var inst: Dictionary = c.s.hand[i]
		var d := CardDb.get_def(inst.id)
		var sel := i == sel_hand
		var afford: bool = d.cost <= c.s.mana
		var edge := Kit.HILITE if sel else (Kit.GOLD if inst.captured else Kit.CARD_EDGE)
		var p := Kit.tappable(Kit.CARD_BG.lightened(0.08) if sel else Kit.CARD_BG, edge,
				3 if sel else 1, _tap_hand.bind(i), 6, 4)
		p.custom_minimum_size = Vector2(w, h)
		p.add_child(Kit.card_face(inst.id, false, inst.captured, afford))
		if not afford and not sel:
			p.modulate = Color(1, 1, 1, 0.6)
		grid.add_child(p)
	if n == 0:
		center.add_child(Kit.label("Handen är tom.", 13, Kit.FAINT))
	col.add_child(center)
	return col


func _overlay_shell(edge: Color) -> Array:
	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.62)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shade.add_child(center)
	var p := Kit.panel(Kit.PANEL, edge, 2, 10, 16)
	p.custom_minimum_size.x = 320
	center.add_child(p)
	var col := Kit.vbox(10)
	p.add_child(col)
	return [shade, col]


func _result_overlay() -> Control:
	var win: bool = c.s.result == "win"
	var parts := _overlay_shell(Kit.GOLD if win else Kit.RED)
	var col: VBoxContainer = parts[1]
	col.add_child(Kit.label("Seger!" if win else "Hjälten har fallit", 28,
			Kit.GOLD if win else Kit.RED, HORIZONTAL_ALIGNMENT_CENTER))
	if win:
		col.add_child(Kit.label("%s är besegrad på %d turer." % [c.s.leader.name, c.s.turn], 14,
				Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER, true))
		col.add_child(Kit.label("Liv kvar: %d/%d" % [c.s.hero_hp, c.s.hero_max], 14,
				Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER))
	else:
		col.add_child(Kit.label("%s har %d liv kvar." % [c.s.leader.name, maxi(0, c.s.leader.hp)], 14,
				Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER, true))
	if not c.s.captured_ids.is_empty():
		var names := []
		for id in c.s.captured_ids:
			names.append(CardDb.get_def(id).name)
		col.add_child(Kit.label("Kapat: " + ", ".join(names), 13, Kit.GOLD,
				HORIZONTAL_ALIGNMENT_CENTER, true))
	col.add_child(Kit.button("Fortsätt", _finish, 18, true))
	return parts[0]


func _log_overlay() -> Control:
	var parts := _overlay_shell(Kit.PANEL_EDGE)
	var col: VBoxContainer = parts[1]
	col.add_child(Kit.label("Logg", 20, Kit.TEXT))
	var sc := ScrollContainer.new()
	sc.custom_minimum_size = Vector2(300, 520)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var bar := sc.get_v_scroll_bar()
	bar.changed.connect(func() -> void: sc.scroll_vertical = int(bar.max_value))
	var lines := Kit.vbox(3)
	lines.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for line in c.events:
		var head: bool = line.begins_with("—")
		lines.add_child(Kit.label(line, 12, Kit.GOLD if head else Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	sc.add_child(lines)
	col.add_child(sc)
	col.add_child(Kit.button("Stäng", _close_log, 16))
	return parts[0]


# --------------------------------------------------------------------------
# Tryck
# --------------------------------------------------------------------------

func _tap_hand(i: int) -> void:
	if c.s.result != "" or i >= c.s.hand.size():
		return
	if sel_hand == i:
		var d := CardDb.get_def(c.s.hand[i].id)
		if d.type == "order" and d.get("target", "none") == "none":
			_run(c.play_card.bind(i, -1))
			return
		sel_hand = -1
		_info("")
		return
	sel_hand = i
	sel_unit = -1
	_info(_card_hint(i))


func _tap_player_slot(lane: int) -> void:
	if c.s.result != "":
		return
	var u = c.s.pboard[lane]
	if sel_hand >= 0:
		var d := _sel_def()
		if d.type == "unit" or d.get("target", "none") == "own_unit":
			_run(c.play_card.bind(sel_hand, lane))
		elif d.get("target", "none") == "enemy_unit":
			_error("%s spelas på en fiendeenhet." % d.name)
		else:
			_error("Tryck på kortet igen för att spela det.")
		return
	if sel_unit >= 0 and u == null:
		if _run(c.move.bind(sel_unit, lane)) and _unit_ready(lane):
			sel_unit = lane
			_info(_unit_hint(lane))
		return
	if u == null:
		_info("Fil %d är tom. Välj ett enhetskort i handen och tryck här för att spela det." % (lane + 1))
		return
	if sel_unit == lane:
		sel_unit = -1
		_info("")
		return
	sel_unit = lane
	sel_hand = -1
	_info(_unit_hint(lane))


func _tap_enemy_slot(lane: int) -> void:
	if c.s.result != "":
		return
	if sel_hand >= 0:
		var d := _sel_def()
		if d.get("target", "none") == "enemy_unit":
			_run(c.play_card.bind(sel_hand, lane))
		elif d.type == "unit":
			_error("Enheter spelas på din egen rad.")
		elif d.get("target", "none") == "own_unit":
			_error("%s spelas på en av dina enheter." % d.name)
		else:
			_error("Tryck på kortet igen för att spela det.")
		return
	if sel_unit >= 0:
		_run(c.attack.bind(sel_unit, lane))
		return
	var u = c.s.eboard[lane]
	if u == null:
		_info("Fil %d på fiendens sida är tom." % (lane + 1))
		return
	var d := CardDb.get_def(u.id)
	var t := "%s %d/%d." % [d.name, c.unit_attack("e", lane), u.health]
	if d.get("text", "") != "":
		t += " " + d.text
	for it in c.intents():
		if it.from == lane:
			t += " Slår %s för %d nästa fiendetur." % [
				"hjälten" if it.target < 0 else "fil %d" % (it.target + 1), it.dmg]
	_info(t)


func _tap_leader() -> void:
	if c.s.result != "":
		return
	if sel_unit >= 0:
		_run(c.attack.bind(sel_unit, -1))
		return
	var leader: Dictionary = c.s.leader
	var t := "%s har %d/%d liv och spelar %d kort per tur." % [
		leader.name, leader.hp, leader.max_hp, c.s.per_turn]
	if c.ability_text() != "":
		t += " Förmåga: %s." % c.ability_text()
	t += " Dina enheter når ledaren genom en öppen fil: ingen fiende mittemot och ingen Bred fiende bredvid."
	if c.s.no_exhaust_win:
		t += " Bossen måste besegras; en tom kö räcker inte."
	_info(t)


func _tap_queue(i: int) -> void:
	if i >= c.s.queue.size():
		return
	var inst: Dictionary = c.s.queue[i]
	var d := CardDb.get_def(inst.id)
	var t := "%s: %s" % ["Främst i kön" if i == 0 else "Plats %d i kön" % (i + 1), d.name]
	if d.type == "unit":
		t += " %d/%d, kommer i fil %d." % [d.attack, d.health, inst.get("lane", 0) + 1]
	else:
		t += " (order)."
	if d.get("text", "") != "":
		t += " " + d.text
	if i == 0:
		var why := c.kapa_block_reason(0)
		t += (" Kapa kostar %d mana." % c.kapa_cost(0)) if why == "" else " " + why
	else:
		t += " Du kan bara kapa det främsta kortet."
	_info(t)


func _tap_kapa() -> void:
	if c.s.result != "":
		return
	_run(c.kapa.bind(0))


func _undo() -> void:
	if c.undo():
		sel_hand = -1
		sel_unit = -1
		shown_from = mini(shown_from, c.events.size())
		_info("Draget är ångrat.")


func _end_turn() -> void:
	_run(c.end_turn)


func _open_log() -> void:
	log_open = true
	_refresh()


func _close_log() -> void:
	log_open = false
	_refresh()


func _finish() -> void:
	finished.emit(c.s.result, maxi(0, c.s.hero_hp), c.s.captured_ids.duplicate())


# --------------------------------------------------------------------------
# Hjälpfunktioner
# --------------------------------------------------------------------------

## Kör ett kommando från regelkärnan. Lyckas det visas det som hände, annars felet.
func _run(cmd: Callable) -> bool:
	var before := c.events.size()
	var err: String = cmd.call()
	if err != "":
		_error(err)
		return false
	shown_from = before
	message = ""
	sel_hand = -1
	sel_unit = -1
	_refresh()
	return true


func _info(text: String) -> void:
	message = text
	message_error = false
	_refresh()


func _error(text: String) -> void:
	message = text
	message_error = true
	_refresh()


func _sel_def() -> Dictionary:
	return CardDb.get_def(c.s.hand[sel_hand].id)


func _unit_ready(lane: int) -> bool:
	return lane >= 0 and lane < Combat.LANES and c.s.pboard[lane] != null and c.s.pboard[lane].can_attack


func _slot_highlight(side: String, lane: int) -> bool:
	var board: Array = c.s.pboard if side == "p" else c.s.eboard
	if sel_hand >= 0:
		var d := _sel_def()
		if c.s.mana < d.cost:
			return false
		if d.type == "unit":
			return side == "p" and board[lane] == null
		match d.get("target", "none"):
			"enemy_unit":
				return side == "e" and board[lane] != null
			"own_unit":
				return side == "p" and board[lane] != null
		return false
	if sel_unit >= 0:
		if side == "e":
			return board[lane] != null and _unit_ready(sel_unit)
		return board[lane] == null and not c.s.moved and absi(lane - sel_unit) == 1
	return false


func _card_hint(i: int) -> String:
	var inst: Dictionary = c.s.hand[i]
	var d := CardDb.get_def(inst.id)
	var t := "%s (%d mana). " % [d.name, d.cost]
	if d.type == "unit":
		t += "%d/%d. " % [d.attack, d.health]
	if d.get("text", "") != "":
		t += d.text + " "
	if inst.captured:
		t += "Byte från fienden"
		t += ", får Snabb. " if d.type == "unit" and c.s.klass == "kaparen" else ". "
	if d.cost > c.s.mana:
		return t + "För lite mana just nu."
	if d.type == "unit":
		return t + "Tryck på en tom plats på din rad."
	match d.get("target", "none"):
		"enemy_unit":
			return t + "Tryck på en fiendeenhet."
		"own_unit":
			return t + "Tryck på en av dina enheter."
	return t + "Tryck på kortet igen för att spela det."


func _unit_hint(lane: int) -> String:
	var u: Dictionary = c.s.pboard[lane]
	var d := CardDb.get_def(u.id)
	var t := "%s %d/%d. " % [d.name, c.unit_attack("p", lane), u.health]
	if u.can_attack:
		t += "Tryck på en fiendeenhet för att anfalla"
		t += ", eller på ledaren: filen är öppen. " if c.leader_reachable(lane) \
				else ". Ledaren nås inte härifrån. %s " % c.leader_block_reason(lane)
	else:
		t += "Har redan anfallit eller kom in den här turen. "
	if not c.s.moved:
		t += "Tryck på en tom grannplats för att flytta."
	return t
