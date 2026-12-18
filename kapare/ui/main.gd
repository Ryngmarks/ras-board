extends Control
## Appens skal: titel, karta, strid, belöning, händelse, hamn och slut.
##
## Runnen sparas i user:// efter varje steg så att den går att fortsätta senare.
## En strid som avbryts börjar om från början med samma frö.

const RunState = preload("res://core/run.gd")
const Encounters = preload("res://core/encounters.gd")
const CardDb = preload("res://core/cards.gd")
const Kit = preload("res://ui/kit.gd")
const FightView = preload("res://ui/fight_view.gd")

## Var runnen sparas. Testerna sätter en egen sökväg så att spelarens run får vara i fred.
var save_path := "user://kapare_run.txt"

const STEP_INFO := {
	"fight": ["Strid", "En vanlig strid. Belöning: dukater och ett kort."],
	"elite": ["Elit", "Svårare strid. Belöning: mer dukater, ett kort och en relik."],
	"event": ["Händelse", "Något väntar i dimman."],
	"port": ["Hamn", "Köp kort och reliker, ta bort ett kort eller vila."],
	"boss": ["Boss", "Fyrvaktaren väntar vid den släckta fyren."],
}

const RULES := [
	["Målet", "Ta dig genom akt 1: strider, en händelse eller en hamn, och till sist bossen Fyrvaktaren. Hjältens liv följer med mellan striderna."],
	["Din tur", "Fyra filer. Du har 3 mana första turen och 1 mer varje tur, upp till 8. Du drar 2 kort per tur och har högst 6 i handen. Fienden spelar sina första kort innan din första tur."],
	["Fiendens kö", "Du ser de tre kort fienden spelar härnäst. Varje fiendeenhet slår rakt fram: enheten mittemot, annars en Bred granne, annars hjälten. Siffrorna mellan raderna visar vad som kommer."],
	["Kapa", "En gång per tur kan du betala 2 mana (4 för Tunga kort) och ta det främsta kortet i kön till din hand. Det landar aldrig hos fienden. Kapade enheter får Snabb. Låsta kort går inte att kapa."],
	["Dina enheter", "En ny enhet anfaller turen efter, utom Snabba. Den får anfalla vilken fiendeenhet som helst. Ledaren nås bara genom en öppen fil: ingen fiende mittemot och ingen Bred fiende bredvid. En gång per tur får du flytta en enhet till en tom grannplats."],
	["Seger", "Ledaren når 0 liv, eller fiendens kö och rad är tomma (gäller inte bossen). Ångra fungerar tills du drar, kapar eller avslutar turen."],
	["Nyckelord", "Snabb anfaller direkt. Bred skyddar grannfilerna. Sköld tar bort första skadan. Tung kostar 4 att kapa. Låst går inte att kapa."],
]

var run: RunState
var note := ""
var note_error := false
var pick := {"card": -1, "captured": -1, "relic": -1}
var _scroll: ScrollContainer
var _keep_scroll := false


func _ready() -> void:
	RenderingServer.set_default_clear_color(Kit.BG)
	_show_title()


# --------------------------------------------------------------------------
# Skärmar
# --------------------------------------------------------------------------

func _show_title() -> void:
	var col := _screen(false)
	col.add_child(Kit.spacer())
	col.add_child(Kit.label("KAPARE", 48, Kit.GOLD, HORIZONTAL_ALIGNMENT_CENTER))
	col.add_child(Kit.label("Ett roguelite-kortspel i dimman", 16, Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER))
	col.add_child(Kit.label("Prototyp · akt 1", 13, Kit.MUTED, HORIZONTAL_ALIGNMENT_CENTER))
	_add_note(col)
	col.add_child(Kit.spacer())
	col.add_child(Kit.button("Ny run", _new_run, 20, true))
	if FileAccess.file_exists(save_path):
		col.add_child(Kit.button("Fortsätt", _continue_run, 20))
	col.add_child(Kit.button("Så spelar du", _show_rules, 16))
	col.add_child(Kit.spacer())


func _show_rules() -> void:
	var col := _screen()
	col.add_child(Kit.label("Så spelar du", 24, Kit.GOLD))
	for entry in RULES:
		col.add_child(Kit.label(entry[0], 16, Kit.TEXT))
		col.add_child(Kit.label(entry[1], 13, Kit.MUTED, HORIZONTAL_ALIGNMENT_LEFT, true))
	col.add_child(Kit.button("Tillbaka", _show_title, 16))


func _show_state() -> void:
	match run.d.state:
		"map":
			_show_map()
		"fight":
			_show_fight()
		"reward":
			_show_reward()
		"event":
			_show_event()
		"port":
			_show_port()
		_:
			_show_end()


func _show_map() -> void:
	var col := _screen()
	col.add_child(_status_bar())
	col.add_child(Kit.label("Akt 1: Dimbankarna", 22, Kit.TEXT))
	_add_note(col)
	for k in RunState.ACT_STEPS.size():
		var opts: Array = RunState.ACT_STEPS[k]
		var names := []
		for o in opts:
			names.append(STEP_INFO[o][0])
		var done: bool = k < run.d.step
		var now: bool = k == run.d.step
		var step := Kit.vbox(6)
		step.add_child(Kit.label("%d. %s%s" % [k + 1, " eller ".join(names), "  · klar" if done else ""],
				15, Kit.TEXT if now else Kit.FAINT))
		if now:
			for i in opts.size():
				step.add_child(_map_option(i, opts[i]))
		col.add_child(step)
	col.add_child(Kit.button("Till titeln", _show_title, 14))


func _show_fight() -> void:
	_clear()
	var fv := FightView.new()
	fv.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(fv)
	fv.finished.connect(_on_fight_finished)
	var enc := Encounters.get_def(run.d.current.encounter)
	fv.begin(enc, run.d.deck, run.d.hero_hp, run.d.hero_max, run.d.current.seed,
			{"klass": run.d.klass, "relics": run.d.relics}, run.d.gold)


func _show_reward() -> void:
	var r: Dictionary = run.d.pending_reward
	var col := _screen()
	col.add_child(_status_bar())
	col.add_child(Kit.label("Byte efter striden", 22, Kit.TEXT))
	var gains := "+%d dukater" % r.gold
	if r.kind == "boss":
		gains += " · +%d liv" % RunState.BOSS_HEAL
	col.add_child(Kit.label(gains, 15, Kit.GOLD))
	col.add_child(Kit.label("Välj ett i varje rad, eller hoppa över. Tryck igen för att ångra ett val.",
			12, Kit.MUTED, HORIZONTAL_ALIGNMENT_LEFT, true))
	col.add_child(_section("Nytt kort"))
	col.add_child(_card_choice(r.cards, "card", false))
	if not r.captured.is_empty():
		col.add_child(_section("Behåll ett kapat kort"))
		col.add_child(_card_choice(r.captured, "captured", true))
	if not r.relics.is_empty():
		col.add_child(_section("Relik"))
		for i in r.relics.size():
			col.add_child(_relic_panel(r.relics[i], pick.relic == i, _pick.bind("relic", i)))
	col.add_child(Kit.button("Ta med valen", _take_reward, 18, true))


func _show_event() -> void:
	var ev := run.event_def()
	var col := _screen()
	col.add_child(_status_bar())
	col.add_child(Kit.label(ev.title, 24, Kit.GOLD))
	col.add_child(Kit.label(ev.text, 15, Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	for i in ev.options.size():
		col.add_child(Kit.button(ev.options[i], _event_choose.bind(i), 16))


func _show_event_result(title: String, text: String) -> void:
	var col := _screen()
	col.add_child(_status_bar())
	col.add_child(Kit.label(title, 24, Kit.GOLD))
	col.add_child(Kit.label(text, 15, Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	col.add_child(Kit.button("Fortsätt", _show_state, 18, true))


func _show_port() -> void:
	var offers: Dictionary = run.d.current.offers
	var col := _screen()
	col.add_child(_status_bar())
	col.add_child(Kit.label("Hamnen", 24, Kit.GOLD))
	_add_note(col)
	col.add_child(_section("Kort till salu"))
	var flow := _flow()
	for i in offers.cards.size():
		var o: Dictionary = offers.cards[i]
		var item := Kit.vbox(4)
		item.add_child(Kit.card_panel(o.id, Callable()))
		var b := Kit.button("Såld" if o.sold else "%d dukater" % o.price, _port_buy.bind(i), 13)
		b.disabled = o.sold or run.d.gold < o.price
		item.add_child(b)
		flow.add_child(item)
	col.add_child(flow)
	if not offers.relic.is_empty():
		col.add_child(_section("Relik till salu"))
		col.add_child(_relic_panel(offers.relic.id, false, Callable()))
		var rb := Kit.button("Såld" if offers.relic.sold else "%d dukater" % offers.relic.price, _port_buy_relic, 13)
		rb.disabled = offers.relic.sold or run.d.gold < offers.relic.price
		col.add_child(rb)
	col.add_child(_section("Tjänster"))
	var rm := Kit.button("Ta bort ett kort (%d dukater)" % RunState.PORT_REMOVE_PRICE, _show_deck.bind(true), 15)
	rm.disabled = run.d.current.removed or run.d.gold < RunState.PORT_REMOVE_PRICE or run.d.deck.size() <= 5
	col.add_child(rm)
	col.add_child(Kit.button("Vila: läk %d liv och lämna hamnen" % RunState.PORT_REST_HEAL, _port_rest, 15))
	col.add_child(Kit.button("Lämna hamnen", _port_leave, 15, true))


## Leken som kortrutor. I hamnen (`remove`) tar ett tryck bort kortet.
func _show_deck(remove: bool = false) -> void:
	var col := _screen()
	col.add_child(Kit.label("Välj kort att ta bort" if remove else "Leken (%d kort)" % run.d.deck.size(),
			22, Kit.TEXT))
	if remove:
		col.add_child(Kit.label("Det kostar %d dukater. Leken måste ha minst 5 kort kvar." % RunState.PORT_REMOVE_PRICE,
				12, Kit.MUTED, HORIZONTAL_ALIGNMENT_LEFT, true))
	var order := range(run.d.deck.size())
	order.sort_custom(func(a: int, b: int) -> bool:
		var da := CardDb.get_def(run.d.deck[a])
		var db := CardDb.get_def(run.d.deck[b])
		return da.cost < db.cost if da.cost != db.cost else da.name < db.name)
	var flow := _flow()
	for i in order:
		var on_tap := _port_remove.bind(i) if remove else Callable()
		flow.add_child(Kit.card_panel(run.d.deck[i], on_tap))
	col.add_child(flow)
	col.add_child(Kit.button("Tillbaka", _show_state, 16))


func _show_end() -> void:
	var won: bool = run.d.state == "won"
	var col := _screen(false)
	col.add_child(Kit.spacer())
	col.add_child(Kit.label("Akt 1 klar!" if won else "Runnen är slut", 34,
			Kit.GOLD if won else Kit.RED, HORIZONTAL_ALIGNMENT_CENTER))
	var text := ""
	if won:
		text = "Fyrvaktaren är besegrad. Du klarade akten med %d liv kvar och %d kort i leken." % [
			run.d.hero_hp, run.d.deck.size()]
	else:
		text = "Hjälten föll efter %d vunna %s." % [
			run.d.fights_won, "strid" if run.d.fights_won == 1 else "strider"]
	col.add_child(Kit.label(text, 15, Kit.TEXT, HORIZONTAL_ALIGNMENT_CENTER, true))
	var relics := []
	for id in run.d.relics:
		relics.append(RunState.RELICS[id].name)
	col.add_child(Kit.label("%d dukater · reliker: %s" % [run.d.gold, ", ".join(relics) if not relics.is_empty() else "inga"],
			13, Kit.MUTED, HORIZONTAL_ALIGNMENT_CENTER, true))
	col.add_child(Kit.spacer())
	col.add_child(Kit.button("Ny run", _new_run, 20, true))
	col.add_child(Kit.button("Till titeln", _show_title, 16))
	col.add_child(Kit.spacer())


# --------------------------------------------------------------------------
# Delar
# --------------------------------------------------------------------------

func _clear() -> void:
	for ch in get_children():
		remove_child(ch)
		ch.queue_free()


## Töm skärmen och ge tillbaka en kolumn att bygga i. Med `scroll` går den att rulla.
func _screen(scroll: bool = true) -> VBoxContainer:
	var keep := -1
	if _keep_scroll and is_instance_valid(_scroll):
		keep = _scroll.scroll_vertical
	_keep_scroll = false
	_scroll = null
	_clear()
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var insets := Kit.safe_insets(get_viewport())
	margin.add_theme_constant_override("margin_left", 14)
	margin.add_theme_constant_override("margin_right", 14)
	margin.add_theme_constant_override("margin_top", 14 + insets.x)
	margin.add_theme_constant_override("margin_bottom", 14 + insets.y)
	add_child(margin)
	var col := Kit.vbox(12)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if scroll:
		var sc := ScrollContainer.new()
		sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		margin.add_child(sc)
		sc.add_child(col)
		_scroll = sc
		if keep > 0:
			sc.get_v_scroll_bar().changed.connect(func() -> void: sc.scroll_vertical = keep,
					CONNECT_ONE_SHOT)
	else:
		margin.add_child(col)
	return col


func _status_bar() -> Control:
	var p := Kit.panel(Kit.PANEL, Kit.PANEL_EDGE, 1, 8, 8)
	var col := Kit.vbox(4)
	var row := Kit.hbox(12)
	row.add_child(Kit.label("Liv %d/%d" % [run.d.hero_hp, run.d.hero_max], 15, Kit.GREEN))
	row.add_child(Kit.label("%d dukater" % run.d.gold, 15, Kit.GOLD))
	row.add_child(Kit.spacer())
	row.add_child(Kit.button("Lek %d" % run.d.deck.size(), _show_deck.bind(false), 13))
	col.add_child(row)
	if not run.d.relics.is_empty():
		var names := []
		for id in run.d.relics:
			names.append(RunState.RELICS[id].name)
		col.add_child(Kit.label("Reliker: " + ", ".join(names), 12, Kit.MUTED, HORIZONTAL_ALIGNMENT_LEFT, true))
	p.add_child(col)
	return p


func _section(text: String) -> Label:
	return Kit.label(text, 15, Kit.MUTED)


func _flow() -> HFlowContainer:
	var flow := HFlowContainer.new()
	flow.add_theme_constant_override("h_separation", 8)
	flow.add_theme_constant_override("v_separation", 8)
	flow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return flow


func _add_note(col: VBoxContainer) -> void:
	if note == "":
		return
	col.add_child(Kit.label(note, 13, Kit.RED if note_error else Kit.GOLD, HORIZONTAL_ALIGNMENT_LEFT, true))
	note = ""
	note_error = false


func _map_option(i: int, kind: String) -> Control:
	var p := Kit.tappable(Kit.CARD_BG, Kit.GOLD, 2, _choose.bind(i), 8, 10)
	var col := Kit.vbox(3)
	var title: String = STEP_INFO[kind][0]
	if kind == "boss":
		title = "Boss: Fyrvaktaren"
	col.add_child(Kit.label(title, 17, Kit.GOLD))
	col.add_child(Kit.label(STEP_INFO[kind][1], 12, Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	p.add_child(col)
	return p


func _card_choice(ids: Array, key: String, captured: bool) -> Control:
	var flow := _flow()
	for i in ids.size():
		flow.add_child(Kit.card_panel(ids[i], _pick.bind(key, i), pick[key] == i, captured))
	return flow


func _relic_panel(id: String, selected: bool, on_tap: Callable) -> Control:
	var relic: Dictionary = RunState.RELICS[id]
	var p := Kit.tappable(Kit.PANEL, Kit.HILITE if selected else Kit.PANEL_EDGE, 3 if selected else 1,
			on_tap, 8, 10)
	var col := Kit.vbox(2)
	col.add_child(Kit.label(relic.name, 16, Kit.GOLD))
	col.add_child(Kit.label(relic.text, 13, Kit.TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	p.add_child(col)
	return p


# --------------------------------------------------------------------------
# Val
# --------------------------------------------------------------------------

func _new_run() -> void:
	var seeder := RandomNumberGenerator.new()
	seeder.randomize()
	run = RunState.new()
	run.new_run(seeder.randi())
	_save()
	_show_state()


func _continue_run() -> void:
	run = RunState.new()
	if run.from_text(FileAccess.get_file_as_string(save_path)):
		_show_state()
	else:
		note = "Sparfilen gick inte att läsa."
		note_error = true
		_show_title()


func _choose(i: int) -> void:
	run.choose(i)
	_save()
	_show_state()


func _on_fight_finished(result: String, hero_hp: int, captured_ids: Array) -> void:
	run.finish_fight(result, hero_hp, captured_ids)
	pick = {"card": -1, "captured": -1, "relic": -1}
	_save()
	_show_state()


func _pick(key: String, i: int) -> void:
	pick[key] = -1 if pick[key] == i else i
	_keep_scroll = true
	_show_reward()


func _take_reward() -> void:
	run.take_reward(pick.card, pick.captured, pick.relic)
	pick = {"card": -1, "captured": -1, "relic": -1}
	_save()
	_show_state()


func _event_choose(i: int) -> void:
	var title: String = run.event_def().title
	var text := run.event_choose(i)
	_save()
	_show_event_result(title, text)


func _port_buy(i: int) -> void:
	_port_result(run.port_buy_card(i), "Kortet läggs i leken.")


func _port_buy_relic() -> void:
	_port_result(run.port_buy_relic(), "Reliken är din.")


func _port_remove(i: int) -> void:
	var name: String = CardDb.get_def(run.d.deck[i]).name
	_port_result(run.port_remove(i), "%s är borttagen ur leken." % name)


func _port_result(err: String, ok_text: String) -> void:
	note = err if err != "" else ok_text
	note_error = err != ""
	_save()
	_keep_scroll = true
	_show_port()


func _port_rest() -> void:
	run.port_rest()
	note = "Du vilar och läker %d liv." % RunState.PORT_REST_HEAL
	_save()
	_show_state()


func _port_leave() -> void:
	run.port_leave()
	_save()
	_show_state()


func _save() -> void:
	if run.d.state in ["won", "lost"]:
		if FileAccess.file_exists(save_path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path))
		return
	var f := FileAccess.open(save_path, FileAccess.WRITE)
	if f != null:
		f.store_string(run.to_text())
