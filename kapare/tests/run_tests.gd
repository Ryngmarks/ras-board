extends SceneTree
## Huvudlösa tester av regelkärnan.
## Kör: godot --headless --path kapare -s res://tests/run_tests.gd

const Combat = preload("res://core/combat.gd")
const Encounters = preload("res://core/encounters.gd")
const RunState = preload("res://core/run.gd")

var _failures := 0
var _checks := 0
var _current := ""


func _initialize() -> void:
	var tests := [
		"test_fight_start",
		"test_play_unit_and_mana",
		"test_snabb_and_summoning",
		"test_attack_unit_simultaneous",
		"test_leader_needs_open_lane",
		"test_enemy_attacks_and_bred",
		"test_kapa_rules",
		"test_kapa_locked_and_once",
		"test_enemy_play_lane_fallback",
		"test_win_by_exhaustion",
		"test_loss",
		"test_example_turn_a",
		"test_example_turn_b",
		"test_example_turn_c",
		"test_undo",
		"test_determinism",
		"test_boss_phase2_and_fyrljus",
		"test_full_fights_terminate",
		"test_run_flow",
	]
	for t in tests:
		_current = t
		call(t)
	print("")
	if _failures == 0:
		print("OK: %d kontroller i %d tester gick igenom." % [_checks, tests.size()])
		quit(0)
	else:
		print("FEL: %d av %d kontroller misslyckades." % [_failures, _checks])
		quit(1)


func check(cond: bool, what: String) -> void:
	_checks += 1
	if not cond:
		_failures += 1
		print("  FEL i %s: %s" % [_current, what])


func eq(actual, expected, what: String) -> void:
	check(actual == expected, "%s (fick %s, väntade %s)" % [what, str(actual), str(expected)])


# Bygg en tom strid som testerna kan ställa upp för hand.
func blank(hero_hp: int = 40) -> RefCounted:
	var c = Combat.new()
	c.setup({"leader": "Testledare", "hp": 14, "per_turn": 2}, [], hero_hp, 40, 1)
	c.s.turn = 1
	c.s.mana = 3
	c.s.max_mana = 3
	# Ett kort i kön, så att striden inte räknas som vunnen på tom kö.
	c.s.queue = [card(c, "dimtral", 0)]
	return c


func unit(c, id: String, side: String, captured := false) -> Dictionary:
	var inst: Dictionary = c._new_inst(id)
	inst["captured"] = captured
	var u: Dictionary = c._make_unit(inst, side)
	u.can_attack = true
	return u


func card(c, id: String, lane := -1) -> Dictionary:
	var inst: Dictionary = c._new_inst(id)
	if lane >= 0:
		inst["lane"] = lane
	return inst


# --------------------------------------------------------------------------

func test_fight_start() -> void:
	var c = Combat.new()
	var deck := ["matros", "matros", "matros", "muskot", "muskot", "muskot",
		"skyddsplanka", "skyddsplanka", "dacksratta", "dacksratta", "kanonsalva", "antringsgast"]
	c.setup(Encounters.get_def("dimpatrullen"), deck, 40, 40, 7)
	c.start()
	eq(c.s.turn, 1, "första turen är tur 1")
	eq(c.s.mana, 3, "mana börjar på 3")
	eq(c.s.hand.size(), 4, "starthanden har 4 kort")
	eq(c.s.queue.size(), 5, "fienden har spelat 2 av 7 kort")
	var on_board := 0
	for u in c.s.eboard:
		if u != null:
			on_board += 1
	eq(on_board, 2, "två fiendeenheter står på brädet från start")
	eq(c.visible_queue().size(), 3, "tre kort syns i kön")
	eq(c.s.ability.countdown, 3, "ledarförmågan räknar ner från 3")
	c.end_turn()
	eq(c.s.mana, 4, "mana tur 2 är 4")
	eq(c.s.hand.size(), 6, "du drar 2 kort per tur")


func test_play_unit_and_mana() -> void:
	var c = blank()
	c.s.hand = [card(c, "matros"), card(c, "antringsgast")]
	eq(c.play_card(0, 5), "Välj en tom plats på din rad.", "fil utanför brädet nekas")
	eq(c.play_card(0, 1), "", "matros spelas i fil 2")
	eq(c.s.mana, 1, "matros kostar 2")
	check(c.s.pboard[1] != null, "matros står i fil 2")
	eq(c.play_card(0, 2), "För lite mana: kortet kostar 3.", "för lite mana nekas")
	eq(c.play_card(0, 1), "För lite mana: kortet kostar 3.", "mana kontrolleras före plats")


func test_snabb_and_summoning() -> void:
	var c = blank()
	c.s.hand = [card(c, "matros"), card(c, "dacksratta")]
	c.s.eboard[0] = unit(c, "dimtral", "e")
	c.play_card(0, 0)
	check(c.attack(0, 0) != "", "matros kan inte anfalla samma tur")
	c.play_card(0, 1)
	eq(c.attack(1, 0), "", "däcksråtta med Snabb anfaller direkt")
	check(c.s.eboard[0] == null, "dimtrålen dog")


func test_attack_unit_simultaneous() -> void:
	var c = blank()
	c.s.pboard[0] = unit(c, "matros", "p")
	c.s.eboard[2] = unit(c, "dimvakt", "e")
	eq(c.attack(0, 2), "", "anfall mot valfri fiendeenhet")
	eq(c.s.eboard[2].health, 1, "dimvakten tar 2 skada")
	check(c.s.pboard[0] == null, "matrosen tar 2 och dör")
	eq(c.s.discard.size(), 1, "död egen enhet läggs bland spelade kort")
	check(c.attack(0, 2) != "", "död enhet kan inte anfalla")


func test_leader_needs_open_lane() -> void:
	var c = blank()
	c.s.pboard[0] = unit(c, "matros", "p")
	c.s.pboard[3] = unit(c, "matros", "p")
	c.s.eboard[0] = unit(c, "dimtral", "e")
	c.s.eboard[2] = unit(c, "dimvakt", "e")
	eq(c.attack(0, -1), "Filen är inte öppen: en fiende står mittemot.", "stängd fil")
	eq(c.attack(3, -1), "En bred fiende skyddar filen.", "Bred skyddar grannfilen")
	c.s.eboard[2] = null
	eq(c.attack(3, -1), "", "öppen fil når ledaren")
	eq(c.s.leader.hp, 12, "ledaren tar 2")


func test_enemy_attacks_and_bred() -> void:
	var c = blank()
	c.s.eboard[0] = unit(c, "harpunerare", "e")
	c.s.eboard[2] = unit(c, "dimtral", "e")
	c.s.eboard[3] = unit(c, "dimtral", "e")
	c.s.pboard[1] = unit(c, "hamnvakt", "p")
	c.s.queue = [card(c, "dimtral", 1)]
	var intents: Array = c.intents()
	eq(intents.size(), 3, "en avsikt per fiendeenhet")
	eq(intents[0].target, 1, "bred hamnvakt i fil 2 tar anfallet från fil 1")
	eq(intents[1].target, 1, "och från fil 3")
	eq(intents[2].target, -1, "fil 4 går mot hjälten")
	c.end_turn()
	eq(c.s.hero_hp, 39, "hjälten tar 1 från fil 4")
	eq(c.s.pboard[1].health, 1, "hamnvakten tar 3 + 1")
	check(c.s.eboard[0] == null and c.s.eboard[2] == null, "harpunerare och dimtrål dör mot hamnvakten")


func test_kapa_rules() -> void:
	var c = blank()
	c.s.mana = 4
	c.s.queue = [card(c, "dimvakt", 1), card(c, "dimkrake", 0)]
	eq(c.kapa_cost(), 2, "Kapa kostar 2")
	eq(c.kapa(1), "Du kan bara kapa det främsta kortet.", "Kaparen kapar bara det främsta")
	eq(c.kapa(), "", "kapa dimvakten")
	eq(c.s.mana, 3, "2 mana dras och Byte ger 1 tillbaka")
	eq(c.s.hand.size(), 1, "kortet hamnar i handen")
	check(c.s.hand[0].captured, "kortet är märkt som byte")
	eq(c.s.captured_ids, ["dimvakt"], "bytet registreras")
	eq(c.s.queue.size(), 1, "kön blir kortare")
	c.s.kapa_used = false
	eq(c.kapa_cost(), 4, "tunga kort kostar 4")
	eq(c.kapa(), "För lite mana för att kapa: det kostar 4.", "för lite mana för tungt kort")
	# Kapade enheter får Snabb hos Kaparen.
	c.s.mana = 2
	eq(c.play_card(0, 0), "", "spela kapad dimvakt")
	check(c.s.pboard[0].can_attack, "kapad enhet får Snabb")


func test_kapa_locked_and_once() -> void:
	var c = blank()
	c.s.mana = 8
	c.s.queue = [card(c, "fyrvakt", 1), card(c, "dimtral", 0)]
	eq(c.kapa(), "Kortet är låst och går inte att kapa.", "låsta kort kan inte kapas")
	c.s.queue = [card(c, "dimtral", 0), card(c, "dimtral", 1)]
	eq(c.kapa(), "", "första kapningen")
	eq(c.kapa(), "Du har redan kapat den här turen.", "en gång per tur")
	# Äntra: nästa Kapa gratis.
	var d = blank()
	d.s.pboard[0] = unit(d, "antringsgast", "p")
	d.s.queue = [card(d, "dimkrake", 0)]
	d.s.mana = 0
	eq(d.attack(0, -1), "", "äntringsgasten anfaller ledaren")
	eq(d.kapa_cost(), 0, "Äntra gör nästa Kapa gratis")
	eq(d.kapa(), "", "gratis kapning av tungt kort")
	check(not d.s.kapa_free, "gratiskapningen förbrukas")


func test_enemy_play_lane_fallback() -> void:
	var c = blank()
	c.s.eboard[1] = unit(c, "dimtral", "e")
	c.s.queue = [card(c, "harpunerare", 1), card(c, "signalflagga"), card(c, "dimtral", 0)]
	c._enemy_play(2)
	check(c.s.eboard[0] != null and c.s.eboard[0].id == "harpunerare", "upptagen fil 2: harpuneraren tar närmaste lediga")
	eq(c.s.eboard[1].attack, 2, "signalflaggan ger +1 anfall")
	eq(c.s.queue.size(), 1, "två kort spelades")
	for lane in 4:
		c.s.eboard[lane] = unit(c, "dimtral", "e")
	c._enemy_play(1)
	eq(c.s.queue.size(), 1, "full rad: kortet läggs sist i kön igen")


func test_win_by_exhaustion() -> void:
	var c = blank()
	c.s.eboard[0] = unit(c, "dimtral", "e")
	c.s.queue = []
	c.s.pboard[0] = unit(c, "matros", "p")
	c.attack(0, 0)
	eq(c.s.result, "win", "tom kö och tomt bräde ger seger")
	eq(c.play_card(0, 1), "Striden är slut.", "inga drag efter seger")


func test_loss() -> void:
	var c = blank(3)
	c.s.eboard[0] = unit(c, "harpunerare", "e")
	c.s.queue = [card(c, "dimtral", 1)]
	c.end_turn()
	eq(c.s.result, "loss", "hjälten på 0 liv förlorar")


# Läget i rapportens exempel: akt 1, strid 2 mot Dimpatrullen, tur 2.
func example():
	var c = blank(36)
	c.s.turn = 2
	c.s.mana = 4
	c.s.max_mana = 4
	c.s.pboard[0] = unit(c, "dacksratta", "p")
	c.s.eboard[1] = unit(c, "dimvakt", "e")
	c.s.eboard[3] = unit(c, "harpunerare", "e")
	c.s.queue = [card(c, "dimkrake", 0), card(c, "signalflagga"), card(c, "dimtral", 2)]
	c.s.hand = [card(c, "antringsgast"), card(c, "kanonsalva"), card(c, "dacksratta")]
	return c


func test_example_turn_a() -> void:
	var c = example()
	eq(c.attack(0, -1), "En bred fiende skyddar filen.", "däcksråttan i fil 1 når inte ledaren")
	eq(c.play_card(1, 3), "", "A: kanonsalva på harpuneraren")
	check(c.s.eboard[3] == null, "harpuneraren dör")
	eq(c.s.leader.hp, 12, "ledaren tar 2 genom den öppnade filen")
	eq(c.play_card(1, 1), "", "A: däcksråtta i fil 2")
	eq(c.s.mana, 1, "3 mana används")
	c.end_turn()
	eq(c.s.hero_hp, 36, "A: hjälten tar ingen skada")
	check(c.s.eboard[0] != null and c.s.eboard[0].id == "dimkrake", "A: dimkraken landar")
	check(c.s.pboard[0] == null, "A: krakens Inträde dödar första däcksråttan")


func test_example_turn_b() -> void:
	var c = example()
	eq(c.kapa(), "", "B: kapa dimkraken")
	eq(c.s.mana, 0, "B: tung kapning kostar 4")
	eq(c.move(0, 1), "", "B: flytta däcksråttan till fil 2")
	c.end_turn()
	eq(c.s.hero_hp, 33, "B: hjälten tar 3 från harpuneraren")
	check(c.s.pboard[1] == null, "B: däcksråttan stoppar dimvakten men dör")
	check("dimkrake" in c.s.captured_ids, "B: dimkraken är ditt byte")


func test_example_turn_c() -> void:
	var c = example()
	eq(c.play_card(0, 1), "", "C: äntringsgast i fil 2")
	eq(c.play_card(1, 3), "", "C: däcksråtta i fil 4")
	eq(c.s.mana, 0, "C: 4 mana används")
	c.end_turn()
	eq(c.s.hero_hp, 36, "C: hjälten tar ingen skada")
	check(c.s.eboard[1] == null or c.s.eboard[1].id != "dimvakt", "C: dimvakten dör på sitt eget anfall")
	check(c.s.eboard[3] == null or c.s.eboard[3].id != "harpunerare", "C: harpuneraren dör på sitt eget anfall")
	check(c.s.pboard[1] != null and c.s.pboard[1].health == 1, "C: äntringsgasten överlever med 1 liv")
	check(c.s.pboard[0] == null, "C: kraken landar och dödar första däcksråttan")


func test_undo() -> void:
	var c = example()
	var before: Dictionary = c.s.duplicate(true)
	c.play_card(1, 3)
	c.move(0, 1)
	check(c.can_undo(), "ångra är möjligt")
	c.undo()
	c.undo()
	eq(c.s, before, "två ångra återställer läget")
	c.kapa()
	check(not c.can_undo(), "kapning visar ett nytt kort och stänger ångra")


func test_determinism() -> void:
	var a = Combat.new()
	var b = Combat.new()
	var deck := ["matros", "muskot", "skyddsplanka", "dacksratta", "kanonsalva", "antringsgast", "matros", "muskot"]
	a.setup(Encounters.get_def("dimskarven"), deck, 40, 40, 99)
	b.setup(Encounters.get_def("dimskarven"), deck, 40, 40, 99)
	a.start()
	b.start()
	a.end_turn()
	b.end_turn()
	eq(a.s, b.s, "samma frö ger samma strid")


func test_boss_phase2_and_fyrljus() -> void:
	var c = Combat.new()
	c.setup(Encounters.get_def("fyrvaktaren"), ["matros", "matros", "matros", "matros"], 40, 40, 3)
	c.start()
	var q_before: int = c.s.queue.size()
	c._damage_leader(25)
	eq(c.s.boss_phase, 2, "fas 2 vid 25 liv")
	eq(c.s.queue.size(), q_before + 6, "sex kort blandas in")
	c.s.pboard[2] = unit(c, "hamnvakt", "p")
	c._mark_lanes(2)
	eq(c.s.marks.size(), 2, "fas 2 markerar två filer")
	check(2 in c.s.marks, "fyrljuset siktar på din starkaste enhet")
	var hp_before: int = c.s.hero_hp
	c._resolve_marks()
	check(c.s.pboard[2] == null, "hamnvakten (5 liv) dör av fyrljusets 5 skada")
	eq(c.s.hero_hp, hp_before - 5, "den andra markeringen träffar hjälten")
	c.s.queue = []
	c.s.eboard = [null, null, null, null]
	c._check_end()
	eq(c.s.result, "", "bossen kan inte vinnas genom tom kö")


## Spela hela strider med en enkel automatisk spelare och kontrollera att de tar slut.
func test_full_fights_terminate() -> void:
	var lengths := []
	for enc in ["dimpatrullen", "dimskarven", "dimkaptenen", "fyrvaktaren"]:
		for seed_i in 5:
			var c = Combat.new()
			c.setup(Encounters.get_def(enc), RunState.STARTER_DECKS["kaparen"], 40, 40, 1000 + seed_i)
			c.start()
			var guard := 0
			while c.s.result == "" and guard < 40:
				guard += 1
				autoplay_turn(c)
				c.end_turn()
			check(c.s.result != "", "%s med frö %d tar slut (efter %d turer)" % [enc, seed_i, guard])
			if enc != "fyrvaktaren":
				lengths.append(c.s.turn)
	var total := 0
	for n in lengths:
		total += n
	print("  Snittlängd vanliga strider och elit med enkel autospelare: %.1f turer" % (float(total) / lengths.size()))


## Enkel girig spelare: spela billigaste spelbara kort, anfall ledaren om möjligt.
func autoplay_turn(c) -> void:
	var progress := true
	while progress and c.s.result == "":
		progress = false
		for i in range(c.s.hand.size()):
			var d: Dictionary = c.CardDb.get_def(c.s.hand[i].id)
			if d.cost > c.s.mana:
				continue
			var lane := -1
			if d.type == "unit":
				lane = c.s.pboard.find(null)
			elif d.get("target", "none") == "enemy_unit":
				for l in 4:
					if c.s.eboard[l] != null:
						lane = l
						break
			elif d.get("target", "none") == "own_unit":
				for l in 4:
					if c.s.pboard[l] != null:
						lane = l
						break
			if c.play_card(i, lane) == "":
				progress = true
				break
	if c.s.result == "" and c.kapa_block_reason() == "":
		c.kapa()
	for l in 4:
		if c.s.result != "":
			return
		if c.s.pboard[l] == null or not c.s.pboard[l].can_attack:
			continue
		if c.leader_reachable(l):
			c.attack(l, -1)
		else:
			for t in 4:
				if c.s.eboard[t] != null:
					c.attack(l, t)
					break


func test_run_flow() -> void:
	var r = RunState.new()
	r.new_run(42)
	eq(r.d.hero_hp, 40, "runnen börjar med 40 liv")
	eq(r.d.deck.size(), 12, "startleken har 12 kort")
	eq(r.current_options().size(), 1, "steg 1 är en strid")
	var enc: String = r.choose(0)
	check(Encounters.ENCOUNTERS.has(enc), "steg 1 ger ett fiendemöte")
	r.finish_fight("win", 31, ["dimkrake", "dimvakt", "dimkrake"])
	eq(r.d.hero_hp, 31, "hjältens liv följer med")
	eq(r.d.pending_reward.cards.size(), 3, "tre kort att välja mellan")
	eq(r.d.pending_reward.captured, ["dimkrake", "dimvakt"], "byten utan dubbletter")
	r.take_reward(0, 0, -1)
	eq(r.d.deck.size(), 14, "ett kort och ett byte läggs i leken")
	check("dimkrake" in r.d.deck, "bytet finns i leken")
	eq(r.d.step, 1, "vidare till steg 2")
	eq(r.current_options(), ["event", "port"], "steg 2: händelse eller hamn")
	var saved: String = r.to_text()
	var r2 = RunState.new()
	check(r2.from_text(saved), "runnen kan laddas från sparad text")
	eq(r2.d, r.d, "laddad run är identisk")
