extends RefCounted
## Regelkärnan för en strid.
##
## Ingen Node och ingen grafik: hela striden är data i `s`, så att den kan
## sparas som JSON, ångras och testas huvudlöst. UI:t anropar kommandona
## (play_card, kapa, move, attack, end_turn) och ritar om från `s`.
## Kommandona returnerar "" när de lyckas och annars ett felmeddelande på svenska.
##
## Filer räknas 0–3 här och visas som fil 1–4 i spelet.

const CardDb = preload("res://core/cards.gd")

const LANES := 4
const HAND_LIMIT := 6
const MAX_MANA := 8
const START_HAND := 4
const DRAW_PER_TURN := 2
const KAPA_COST := 2
const KAPA_COST_TUNG := 4
const FYRLJUS_DAMAGE := 5
const UNDO_LIMIT := 20

var s: Dictionary = {}
var events: Array = []
var rng := RandomNumberGenerator.new()
var _undo: Array = []


# --------------------------------------------------------------------------
# Start
# --------------------------------------------------------------------------

## Förbered en strid. `opts` kan innehålla "klass" och "relics" från runnen.
func setup(encounter: Dictionary, deck_ids: Array, hero_hp: int, hero_max: int,
		fight_seed: int, opts: Dictionary = {}) -> void:
	rng.seed = fight_seed
	events.clear()
	_undo.clear()
	s = {
		"turn": 0, "mana": 0, "max_mana": 0,
		"hero_hp": hero_hp, "hero_max": hero_max,
		"deck": [], "hand": [], "discard": [],
		"pboard": [null, null, null, null],
		"eboard": [null, null, null, null],
		"queue": [],
		"leader": {
			"name": encounter.get("leader", "Ledare"),
			"hp": encounter.get("hp", 10), "max_hp": encounter.get("hp", 10),
		},
		"ability": {},
		"per_turn": encounter.get("per_turn", 2),
		"rule": encounter.get("rule", ""),
		"no_exhaust_win": encounter.get("no_exhaust_win", false),
		"boss_phase": 1,
		"phase2_at": encounter.get("phase2_at", -1),
		"phase2_cards": encounter.get("phase2_cards", []).duplicate(true),
		"marks": [],
		"kapa_used": false, "kapa_free": false, "kapa_free_first": false,
		"moved": false,
		"captured_ids": [],
		"result": "",
		"klass": opts.get("klass", "kaparen"),
		"relics": opts.get("relics", []).duplicate(),
		"next_uid": 1,
	}
	if encounter.has("ability"):
		var ab: Dictionary = encounter["ability"].duplicate(true)
		ab["countdown"] = ab["every"]
		s.ability = ab
	for id in deck_ids:
		s.deck.append(_new_inst(id))
	for band in encounter.get("bands", []):
		var part := []
		for entry in band:
			var inst := _new_inst(entry[0])
			inst["lane"] = entry[1]
			part.append(inst)
		_shuffle(part)
		s.queue.append_array(part)


## Blanda leken, dra starthanden, låt fienden spela sina första kort och börja tur 1.
func start() -> void:
	if "anterhake" in s.relics:
		s.kapa_free_first = true
	_shuffle(s.deck)
	_draw(START_HAND)
	_log("Striden börjar mot %s." % s.leader.name)
	_enemy_play(s.per_turn)
	_begin_player_turn()


# --------------------------------------------------------------------------
# Kommandon
# --------------------------------------------------------------------------

## Spela kortet på plats `hand_index`. Enheter behöver en tom egen fil,
## order med mål behöver en fiende- eller egen enhet i filen `lane`.
func play_card(hand_index: int, lane: int = -1) -> String:
	if s.result != "":
		return "Striden är slut."
	if hand_index < 0 or hand_index >= s.hand.size():
		return "Inget kort valt."
	var inst: Dictionary = s.hand[hand_index]
	var d := CardDb.get_def(inst.id)
	var cost: int = d.cost
	if cost > s.mana:
		return "För lite mana: kortet kostar %d." % cost
	if d.type == "unit":
		if lane < 0 or lane >= LANES or s.pboard[lane] != null:
			return "Välj en tom plats på din rad."
		_snapshot()
		s.mana -= cost
		s.hand.remove_at(hand_index)
		s.pboard[lane] = _make_unit(inst, "p")
		_log("Du spelar %s i fil %d." % [d.name, lane + 1])
		_on_play(d.get("on_play", ""), "p", lane)
	else:
		var target: String = d.get("target", "none")
		if target == "enemy_unit" and not _valid_unit(s.eboard, lane):
			return "Välj en fiendeenhet."
		if target == "own_unit" and not _valid_unit(s.pboard, lane):
			return "Välj en egen enhet."
		_snapshot()
		s.mana -= cost
		s.hand.remove_at(hand_index)
		s.discard.append(inst)
		_log("Du spelar %s." % d.name)
		_apply_order(d.get("effect", ""), "p", lane)
	_check_end()
	return ""


## Kapa kortet på plats `index` i fiendens kö. Bara Siaren får välja annat än det främsta.
func kapa(index: int = 0) -> String:
	var err := kapa_block_reason(index)
	if err != "":
		return err
	var cost := kapa_cost(index)
	s.mana -= cost
	s.kapa_used = true
	if cost == 0:
		if s.kapa_free:
			s.kapa_free = false
		else:
			s.kapa_free_first = false
	var inst: Dictionary = s.queue[index]
	s.queue.remove_at(index)
	inst.erase("lane")
	inst["captured"] = true
	s.hand.append(inst)
	s.captured_ids.append(inst.id)
	var d := CardDb.get_def(inst.id)
	_log("Du kapar %s för %d mana." % [d.name, cost])
	match d.get("on_capture", ""):
		"gain_mana1":
			s.mana += 1
			_log("Byte: du får 1 mana.")
	# Ett nytt kort i kön blir synligt, så tidigare drag går inte längre att ångra.
	_undo.clear()
	_check_end()
	return ""


## Flytta en egen enhet till en tom plats i grannfilen. En gång per tur.
func move(from_lane: int, to_lane: int) -> String:
	if s.result != "":
		return "Striden är slut."
	if s.moved:
		return "Du har redan flyttat en enhet den här turen."
	if not _valid_unit(s.pboard, from_lane):
		return "Välj en egen enhet."
	if to_lane < 0 or to_lane >= LANES or absi(to_lane - from_lane) != 1:
		return "En enhet kan bara flytta till grannfilen."
	if s.pboard[to_lane] != null:
		return "Platsen är upptagen."
	_snapshot()
	s.pboard[to_lane] = s.pboard[from_lane]
	s.pboard[from_lane] = null
	s.moved = true
	_log("Du flyttar %s till fil %d." % [_name_of(s.pboard[to_lane]), to_lane + 1])
	return ""


## Anfall med enheten i `from_lane`. `target_lane` -1 betyder fiendens ledare.
func attack(from_lane: int, target_lane: int) -> String:
	if s.result != "":
		return "Striden är slut."
	if not _valid_unit(s.pboard, from_lane):
		return "Välj en egen enhet."
	var u: Dictionary = s.pboard[from_lane]
	if not u.can_attack:
		return "%s kan inte anfalla nu." % _name_of(u)
	if target_lane == -1:
		var why := leader_block_reason(from_lane)
		if why != "":
			return why
		_snapshot()
		u.can_attack = false
		var dmg := _atk("p", from_lane)
		_log("%s anfaller ledaren." % _name_of(u))
		_damage_leader(dmg)
		_on_leader_hit(u)
	else:
		if not _valid_unit(s.eboard, target_lane):
			return "Ingen fiende där."
		_snapshot()
		u.can_attack = false
		_fight("p", from_lane, "e", target_lane)
	_check_end()
	return ""


## Avsluta turen och låt fienden agera: fyrljus, anfall, nya kort, nedräkning.
func end_turn() -> String:
	if s.result != "":
		return "Striden är slut."
	_undo.clear()
	_log("— Fiendens tur —")
	_resolve_marks()
	if _check_end():
		return ""
	for lane in LANES:
		if s.eboard[lane] == null:
			continue
		_enemy_attack(lane)
		if _check_end():
			return ""
	_enemy_play(s.per_turn)
	if _check_end():
		return ""
	_tick_ability()
	if _check_end():
		return ""
	_begin_player_turn()
	return ""


func can_undo() -> bool:
	return not _undo.is_empty() and s.result == ""


## Ångra senaste draget. Fungerar tills ett nytt kort dras, kapas eller fienden agerar.
func undo() -> bool:
	if not can_undo():
		return false
	var snap: Dictionary = _undo.pop_back()
	s = snap.s
	rng.state = snap.rng
	events.resize(snap.events)
	return true


# --------------------------------------------------------------------------
# Frågor för UI och tester
# --------------------------------------------------------------------------

func kapa_cost(index: int = 0) -> int:
	if index >= s.queue.size():
		return -1
	if s.kapa_free or s.kapa_free_first:
		return 0
	if "tung" in CardDb.keywords(s.queue[index].id):
		return KAPA_COST_TUNG
	return KAPA_COST


## Varför Kapa inte går just nu, eller "" om den går.
func kapa_block_reason(index: int = 0) -> String:
	if s.result != "":
		return "Striden är slut."
	if s.kapa_used:
		return "Du har redan kapat den här turen."
	if s.queue.is_empty():
		return "Kön är tom."
	if index != 0 and s.klass != "siaren":
		return "Du kan bara kapa det främsta kortet."
	if index >= mini(s.queue.size(), visible_queue_count()):
		return "Kortet syns inte än."
	if "barlast" in s.relics and s.turn == 1:
		return "Barlast: du kan inte kapa första turen."
	if "last" in CardDb.keywords(s.queue[index].id):
		return "Kortet är låst och går inte att kapa."
	if s.hand.size() >= HAND_LIMIT:
		return "Handen är full."
	var cost := kapa_cost(index)
	if cost > s.mana:
		return "För lite mana för att kapa: det kostar %d." % cost
	return ""


## Varför enheten i `from_lane` inte når ledaren, eller "" om den gör det.
func leader_block_reason(from_lane: int) -> String:
	if s.eboard[from_lane] != null:
		return "Filen är inte öppen: en fiende står mittemot."
	if _bred_neighbor(s.eboard, from_lane) >= 0:
		return "En bred fiende skyddar filen."
	return ""


func leader_reachable(lane: int) -> bool:
	return lane >= 0 and lane < LANES and leader_block_reason(lane) == ""


func visible_queue_count() -> int:
	return 4 if "kikare" in s.relics else 3


func visible_queue() -> Array:
	return s.queue.slice(0, mini(s.queue.size(), visible_queue_count()))


## Vart varje fiendeenhet anfaller nästa fiendetur: {from, target (fil eller -1 = hjälten), dmg}.
func intents() -> Array:
	var out := []
	for lane in LANES:
		if s.eboard[lane] != null:
			out.append({"from": lane, "target": _enemy_target(lane), "dmg": _atk("e", lane)})
	return out


func unit_attack(side: String, lane: int) -> int:
	return _atk(side, lane)


func ability_text() -> String:
	if s.ability.is_empty():
		return ""
	var n: int = s.ability.countdown
	return "%s om %d %s" % [s.ability.text, n, "tur" if n == 1 else "turer"]


# --------------------------------------------------------------------------
# Fiendens tur
# --------------------------------------------------------------------------

func _enemy_target(lane: int) -> int:
	if s.pboard[lane] != null:
		return lane
	return _bred_neighbor(s.pboard, lane)


func _enemy_attack(lane: int) -> void:
	var target := _enemy_target(lane)
	if target >= 0:
		_fight("e", lane, "p", target)
	else:
		var dmg := _atk("e", lane)
		_log("%s anfaller hjälten för %d." % [_name_of(s.eboard[lane]), dmg])
		_damage_hero(dmg)


## Fienden spelar de främsta korten i kön. Är alla platser fulla läggs kortet sist.
func _enemy_play(count: int) -> void:
	var played := 0
	while played < count and not s.queue.is_empty():
		played += 1
		var inst: Dictionary = s.queue.pop_front()
		var d := CardDb.get_def(inst.id)
		if d.type == "unit":
			var lane := _free_lane_near(s.eboard, inst.get("lane", 0))
			if lane < 0:
				s.queue.append(inst)
				_log("Fiendens rad är full; %s läggs sist i kön." % d.name)
				continue
			s.eboard[lane] = _make_unit(inst, "e")
			_log("Fienden spelar %s i fil %d." % [d.name, lane + 1])
			_on_play(d.get("on_play", ""), "e", lane)
		else:
			_log("Fienden spelar %s." % d.name)
			_apply_order(d.get("effect", ""), "e", -1)


func _tick_ability() -> void:
	if s.ability.is_empty():
		return
	s.ability.countdown -= 1
	if s.ability.countdown > 0:
		return
	s.ability.countdown = s.ability.every
	match s.ability.kind:
		"spawn":
			var lane := _free_lane_near(s.eboard, 0)
			if lane >= 0:
				s.eboard[lane] = _make_unit(_new_inst(s.ability.card), "e")
				_log("%s kallar på %s i fil %d." % [s.leader.name, CardDb.get_def(s.ability.card).name, lane + 1])
		"heal_all1":
			for u in s.eboard:
				if u != null:
					u.health += 1
					u.max_health += 1
			_log("%s ger alla fiendeenheter +1 liv." % s.leader.name)
		"fyrljus":
			_mark_lanes(2 if s.boss_phase == 2 else 1)


## Fyrljuset siktar på dina starkaste enheter, annars på slumpade filer.
func _mark_lanes(count: int) -> void:
	var units := []
	for lane in LANES:
		var u = s.pboard[lane]
		if u != null:
			units.append({"lane": lane, "v": u.attack + u.health})
	units.sort_custom(func(a, b): return a.v > b.v)
	var marks := []
	for entry in units:
		if marks.size() < count:
			marks.append(entry.lane)
	var free := []
	for lane in LANES:
		if not lane in marks:
			free.append(lane)
	_shuffle(free)
	while marks.size() < count and not free.is_empty():
		marks.append(free.pop_back())
	marks.sort()
	s.marks = marks
	var names := []
	for lane in marks:
		names.append("fil %d" % (lane + 1))
	_log("Fyrljuset riktas mot %s: %d skada nästa tur." % [", ".join(names), FYRLJUS_DAMAGE])


func _resolve_marks() -> void:
	for lane in s.marks:
		if s.pboard[lane] != null:
			_log("Fyrljuset träffar %s." % _name_of(s.pboard[lane]))
			_damage_unit("p", lane, FYRLJUS_DAMAGE)
		else:
			_log("Fyrljuset träffar hjälten.")
			_damage_hero(FYRLJUS_DAMAGE)
	s.marks = []


func _start_phase2() -> void:
	s.boss_phase = 2
	for entry in s.phase2_cards:
		var inst := _new_inst(entry[0])
		inst["lane"] = entry[1]
		s.queue.append(inst)
	_shuffle(s.queue)
	_undo.clear()
	_log("%s går in i fas 2: sex nya kort blandas in i kön." % s.leader.name)


# --------------------------------------------------------------------------
# Din tur
# --------------------------------------------------------------------------

func _begin_player_turn() -> void:
	s.turn += 1
	s.max_mana = mini(MAX_MANA, s.turn + 2)
	if "barlast" in s.relics:
		s.max_mana += 1
	s.mana = s.max_mana
	s.kapa_used = false
	s.moved = false
	for u in s.pboard:
		if u != null:
			u.can_attack = true
	if s.turn > 1:
		_draw(DRAW_PER_TURN)
	_log("— Din tur %d —" % s.turn)


func _draw(count: int) -> void:
	for i in count:
		if s.deck.is_empty():
			if s.discard.is_empty():
				break
			s.deck = s.discard
			s.discard = []
			_shuffle(s.deck)
		var inst: Dictionary = s.deck.pop_back()
		if s.hand.size() >= HAND_LIMIT:
			s.discard.append(inst)
			_log("Handen är full: %s slängs." % CardDb.get_def(inst.id).name)
		else:
			s.hand.append(inst)
	_undo.clear()


# --------------------------------------------------------------------------
# Effekter
# --------------------------------------------------------------------------

func _on_play(effect: String, side: String, lane: int) -> void:
	match effect:
		"damage_opposite2":
			_damage_unit(_other(side), lane, 2)
		"buff_captured":
			for u in _board(side):
				if u != null and u.captured:
					u.attack += 1
					u.health += 1
					u.max_health += 1
		"heal_self3":
			_heal(side, 3)


func _apply_order(effect: String, side: String, lane: int) -> void:
	var opp := _other(side)
	match effect:
		"damage1":
			_damage_unit(opp, lane, 1)
		"kanonsalva":
			_damage_unit(opp, lane, 2)
			if side == "p" and leader_reachable(lane):
				_damage_leader(2)
		"give_shield":
			var u = _board(side)[lane]
			if u != null:
				u.shield = true
		"damage_all1":
			for l in LANES:
				_damage_unit(opp, l, 1)
		"destroy":
			if _board(opp)[lane] != null:
				_kill(opp, lane)
		"buff_board1":
			for u in _board(side):
				if u != null:
					u.attack += 1


func _on_leader_hit(u: Dictionary) -> void:
	match CardDb.get_def(u.id).get("on_leader_hit", ""):
		"free_kapa":
			s.kapa_free = true
			_log("Äntra: nästa Kapa kostar 0.")
		"draw1":
			_draw(1)
			_log("Äntra: du drar ett kort.")


# --------------------------------------------------------------------------
# Skada och död
# --------------------------------------------------------------------------

func _fight(side_a: String, lane_a: int, side_b: String, lane_b: int) -> void:
	var a: Dictionary = _board(side_a)[lane_a]
	var b: Dictionary = _board(side_b)[lane_b]
	var atk_a := _atk(side_a, lane_a)
	var atk_b := _atk(side_b, lane_b)
	_log("%s (%d) och %s (%d) möts." % [_name_of(a), atk_a, _name_of(b), atk_b])
	_damage_unit(side_b, lane_b, atk_a)
	_damage_unit(side_a, lane_a, atk_b)


func _damage_unit(side: String, lane: int, amount: int) -> void:
	if lane < 0 or lane >= LANES or amount <= 0:
		return
	var u = _board(side)[lane]
	if u == null:
		return
	if u.shield:
		u.shield = false
		_log("Skölden skyddar %s." % _name_of(u))
		return
	u.health -= amount
	if u.health <= 0:
		_kill(side, lane)


func _kill(side: String, lane: int) -> void:
	var u: Dictionary = _board(side)[lane]
	_board(side)[lane] = null
	_log("%s dör." % _name_of(u))
	if side == "p":
		s.discard.append({"uid": u.uid, "id": u.id, "captured": u.captured})


func _damage_leader(amount: int) -> void:
	if amount <= 0:
		return
	s.leader.hp -= amount
	_log("%s tar %d skada." % [s.leader.name, amount])
	if s.phase2_at > 0 and s.boss_phase == 1 and s.leader.hp <= s.phase2_at and s.leader.hp > 0:
		_start_phase2()


func _damage_hero(amount: int) -> void:
	if amount <= 0:
		return
	s.hero_hp -= amount


func _heal(side: String, amount: int) -> void:
	if side == "e":
		s.leader.hp = mini(s.leader.max_hp, s.leader.hp + amount)
	else:
		s.hero_hp = mini(s.hero_max, s.hero_hp + amount)


func _check_end() -> bool:
	if s.result != "":
		return true
	if s.hero_hp <= 0:
		s.result = "loss"
		_log("Hjälten har fallit.")
	elif s.leader.hp <= 0:
		s.result = "win"
		_log("%s är besegrad." % s.leader.name)
	elif not s.no_exhaust_win and s.queue.is_empty() and _board_empty(s.eboard):
		s.result = "win"
		_log("Kön och fiendens rad är tomma: seger.")
	return s.result != ""


# --------------------------------------------------------------------------
# Hjälpfunktioner
# --------------------------------------------------------------------------

func _new_inst(id: String) -> Dictionary:
	var inst := {"uid": s.next_uid, "id": id, "captured": false}
	s.next_uid += 1
	return inst


func _make_unit(inst: Dictionary, side: String) -> Dictionary:
	var d := CardDb.get_def(inst.id)
	var kw: Array = d.get("keywords", []).duplicate()
	var u := {
		"uid": inst.uid, "id": inst.id,
		"attack": d.attack, "health": d.health, "max_health": d.health,
		"kw": kw, "shield": "skold" in kw, "can_attack": false,
		"captured": inst.get("captured", false),
	}
	if side == "p":
		if u.captured and s.klass == "kaparen" and not "snabb" in kw:
			kw.append("snabb")
		if u.captured and "tjuvhandske" in s.relics:
			u.attack += 1
			u.health += 1
			u.max_health += 1
		u.can_attack = "snabb" in kw
	elif s.rule == "new_enemy_shield":
		u.shield = true
	return u


## Anfall inklusive Granne-bonus från Skeppskatt bredvid.
func _atk(side: String, lane: int) -> int:
	var board := _board(side)
	var u = board[lane]
	if u == null:
		return 0
	var total: int = u.attack
	for n in [lane - 1, lane + 1]:
		if n >= 0 and n < LANES and board[n] != null:
			if CardDb.get_def(board[n].id).get("aura", "") == "neighbor_attack1":
				total += 1
	return maxi(0, total)


func _bred_neighbor(board: Array, lane: int) -> int:
	for n in [lane - 1, lane + 1]:
		if n >= 0 and n < LANES and board[n] != null and "bred" in board[n].kw:
			return n
	return -1


func _free_lane_near(board: Array, preferred: int) -> int:
	var pref := clampi(preferred, 0, LANES - 1)
	for dist in LANES:
		for cand in [pref - dist, pref + dist]:
			if cand >= 0 and cand < LANES and board[cand] == null:
				return cand
	return -1


func _board(side: String) -> Array:
	return s.pboard if side == "p" else s.eboard


func _other(side: String) -> String:
	return "e" if side == "p" else "p"


func _board_empty(board: Array) -> bool:
	for u in board:
		if u != null:
			return false
	return true


func _valid_unit(board: Array, lane: int) -> bool:
	return lane >= 0 and lane < LANES and board[lane] != null


func _name_of(u: Dictionary) -> String:
	return CardDb.get_def(u.id).name


func _shuffle(arr: Array) -> void:
	for i in range(arr.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = arr[i]
		arr[i] = arr[j]
		arr[j] = tmp


func _snapshot() -> void:
	_undo.append({"s": s.duplicate(true), "rng": rng.state, "events": events.size()})
	if _undo.size() > UNDO_LIMIT:
		_undo.pop_front()


func _log(text: String) -> void:
	events.append(text)
