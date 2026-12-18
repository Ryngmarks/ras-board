extends SceneTree
## Spelar en hel run genom UI:t med samma tryck som en spelare gör, och sparar
## skärmbilder längs vägen när det finns en skärm.
##
##   godot --headless --path . -s res://tests/ui_run.gd            (bara körning)
##   godot --path . -s res://tests/ui_run.gd -- /sökväg/till/bilder  (med bilder)
##
## Avslutas med kod 0 om runnen nådde ett slut utan fel, annars 1.

const RunState = preload("res://core/run.gd")
const CardDb = preload("res://core/cards.gd")

var out_dir := ""
var main: Control
var shots := {}


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() > 0 and DisplayServer.get_name() != "headless":
		out_dir = args[0]
		DirAccess.make_dir_recursive_absolute(out_dir)
	_go.call_deferred()


func _go() -> void:
	main = load("res://ui/main.tscn").instantiate()
	main.save_path = "user://test_ui_run.txt"
	root.add_child(main)
	await _shot("01_titel")
	main._show_rules()
	await _shot("02_regler")
	main.run = RunState.new()
	main.run.new_run(4242)
	main._show_state()
	await _shot("03_karta")

	var fights := 0
	for step in 80:
		var state: String = main.run.d.state
		if state == "won" or state == "lost":
			break
		match state:
			"map":
				main._choose(0)
			"fight":
				fights += 1
				await _play_fight(main.get_child(0), fights)
			"reward":
				await _shot("20_belöning_%d" % fights, true)
				var r: Dictionary = main.run.d.pending_reward
				main._pick("card", 0)
				if not r.captured.is_empty():
					main._pick("captured", 0)
				if not r.relics.is_empty():
					main._pick("relic", 0)
				await _shot("21_belöning_vald_%d" % fights, true)
				main._take_reward()
			"event":
				await _shot("30_händelse", true)
				main._event_choose(0)
				await _shot("31_händelse_utfall", true)
				main._show_state()
			"port":
				await _shot("40_hamn", true)
				main._port_buy(0)
				main._port_leave()
	await _shot("90_slut")
	var state_end: String = main.run.d.state
	print("Runnen slutade: %s efter %d strider, %d liv, %d kort i leken." % [
		state_end, fights, main.run.d.hero_hp, main.run.d.deck.size()])

	# Bossen direkt, med en hamn före, så att båda syns även när autospelaren förlorar tidigt.
	main.run = RunState.new()
	main.run.new_run(77)
	main.run.d.step = 1
	main._choose(1)
	await _shot("40_hamn", true)
	main._port_leave()
	main.run.d.step = 3
	main._choose(0)
	await _play_fight(main.get_child(0), 9)
	print("Bosstriden slutade: %s." % main.run.d.state)
	quit(0 if state_end in ["won", "lost"] else 1)


## Spela striden med enkla val, via samma tryckfunktioner som skärmen använder.
func _play_fight(fv: Control, n: int) -> void:
	var c = fv.c
	await _shot("1%d_strid_start" % n, n == 1 or c.s.no_exhaust_win)
	for turn in 40:
		if c.s.result != "":
			break
		if c.kapa_block_reason(0) == "" and CardDb.get_def(c.s.queue[0].id).type == "unit":
			fv._tap_kapa()
		var progress := true
		while progress and c.s.result == "":
			progress = false
			for i in c.s.hand.size():
				var d := CardDb.get_def(c.s.hand[i].id)
				if d.cost > c.s.mana:
					continue
				var target: String = d.get("target", "none")
				var lane := -1
				if d.type == "unit":
					lane = c.s.pboard.find(null)
				elif target == "enemy_unit":
					lane = _first_unit(c.s.eboard)
				elif target == "own_unit":
					lane = _first_unit(c.s.pboard)
				else:
					lane = -2
				if lane == -1:
					continue
				fv._tap_hand(i)
				if turn == 1 and n == 1 and not shots.has("selected"):
					shots["selected"] = true
					await _shot("12_kort_valt")
				if lane == -2:
					fv._tap_hand(i)
				elif d.type == "unit" or target == "own_unit":
					fv._tap_player_slot(lane)
				else:
					fv._tap_enemy_slot(lane)
				progress = true
				break
		for lane in 4:
			if c.s.result != "":
				break
			var u = c.s.pboard[lane]
			if u == null or not u.can_attack:
				continue
			fv._tap_player_slot(lane)
			if n == 1 and turn == 2 and not shots.has("unit"):
				shots["unit"] = true
				await _shot("13_enhet_vald")
			if c.leader_reachable(lane):
				fv._tap_leader()
			else:
				var t := _first_unit(c.s.eboard)
				if t >= 0:
					fv._tap_enemy_slot(t)
				else:
					fv._tap_player_slot(lane)
		if c.s.result == "":
			fv._end_turn()
			if c.s.no_exhaust_win and not c.s.marks.is_empty() and not shots.has("boss"):
				shots["boss"] = true
				await _shot("15_boss_fyrljus")
			elif n == 1 and turn == 1:
				await _shot("14_strid_tur2")
	await _shot("1%d_strid_slut" % n, n == 1 or c.s.no_exhaust_win)
	fv._finish()


func _first_unit(board: Array) -> int:
	for lane in board.size():
		if board[lane] != null:
			return lane
	return -1


## Spara en skärmbild om det finns en skärm och `take` är sant.
func _shot(name: String, take: bool = true) -> void:
	if not take or out_dir == "":
		await process_frame
		return
	for i in 4:
		await process_frame
	await RenderingServer.frame_post_draw
	var img := root.get_texture().get_image()
	img.save_png(out_dir.path_join(name + ".png"))
