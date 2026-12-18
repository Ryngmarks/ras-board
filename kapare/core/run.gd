extends RefCounted
## En run: hjältens liv, leken, dukater, reliker och var på kartan spelaren är.
##
## Allt tillstånd ligger i `d` och sparas som Godot-text (var_to_str), som till
## skillnad från JSON behåller heltal som heltal. Prototypen innehåller akt 1.

const CardDb = preload("res://core/cards.gd")
const Encounters = preload("res://core/encounters.gd")

const HERO_MAX := 40
const BOSS_HEAL := 15
const PORT_REST_HEAL := 12
const PORT_REMOVE_PRICE := 60

const STARTER_DECKS := {
	"kaparen": [
		"matros", "matros", "matros", "muskot", "muskot", "muskot",
		"skyddsplanka", "skyddsplanka", "dacksratta", "dacksratta", "kanonsalva", "antringsgast",
	],
}

## Akt 1: strid, händelse eller hamn, strid eller elit, boss.
const ACT_STEPS := [["fight"], ["event", "port"], ["fight", "elite"], ["boss"]]

const RELICS := {
	"anterhake": {"name": "Änterhake", "text": "Första kapningen varje strid kostar 0."},
	"kikare": {"name": "Kikare", "text": "Du ser fyra kort i kön i stället för tre."},
	"tjuvhandske": {"name": "Tjuvhandske", "text": "Kapade enheter får +1/+1."},
	"saltad_skorpa": {"name": "Saltad skorpa", "text": "Läk 3 liv efter varje vunnen strid."},
	"barlast": {"name": "Barlast", "text": "+1 mana varje tur, men du kan inte kapa första turen."},
}

const EVENTS := {
	"vrakgods": {
		"title": "Vrakgods",
		"text": "Ett halvsjunket skepp ligger i dimman. Lasten går att nå, men det kostar.",
		"options": ["Ge 6 liv och ta ett sällsynt kort", "Gå vidare"],
	},
	"dimfyren": {
		"title": "Den släckta fyren",
		"text": "En gammal fyrvaktare erbjuder hjälp i utbyte mot en tjänst.",
		"options": ["Ta 30 dukater", "Ta bort en Musköt ur leken"],
	},
}

var d: Dictionary = {}
var rng := RandomNumberGenerator.new()


func new_run(seed_value: int, klass: String = "kaparen") -> void:
	rng.seed = seed_value
	d = {
		"seed": seed_value, "klass": klass,
		"hero_hp": HERO_MAX, "hero_max": HERO_MAX, "gold": 0,
		"deck": STARTER_DECKS[klass].duplicate(), "relics": [],
		"act": 1, "step": 0, "state": "map",
		"used_encounters": [], "current": {}, "pending_reward": {},
		"fights_won": 0, "rng_state": 0,
	}


func current_options() -> Array:
	if d.step >= ACT_STEPS.size():
		return []
	return ACT_STEPS[d.step]


## Välj ett alternativ på kartan. Returnerar fiendemötets id för strider, annars "".
func choose(option_index: int) -> String:
	var option: String = current_options()[option_index]
	match option:
		"fight", "elite", "boss":
			var kind: String = "normal" if option == "fight" else option
			var enc := _pick_encounter(kind)
			d.used_encounters.append(enc)
			d.current = {"kind": "fight", "encounter": enc, "seed": rng.randi()}
			d.state = "fight"
			return enc
		"event":
			var keys := EVENTS.keys()
			d.current = {"kind": "event", "event": keys[rng.randi_range(0, keys.size() - 1)]}
			d.state = "event"
		"port":
			d.current = {"kind": "port", "offers": _port_offers(), "removed": false}
			d.state = "port"
	return ""


## Stridens utfall. Vid seger skapas belöningen som spelaren sedan väljer ur.
func finish_fight(result: String, hero_hp: int, captured_ids: Array) -> void:
	if result != "win":
		d.hero_hp = 0
		d.state = "lost"
		return
	d.hero_hp = hero_hp
	d.fights_won += 1
	if "saltad_skorpa" in d.relics:
		d.hero_hp = mini(d.hero_max, d.hero_hp + 3)
	var kind: String = Encounters.get_def(d.current.encounter).kind
	var gold := 60
	if kind == "normal":
		gold = rng.randi_range(15, 25)
	elif kind == "elite":
		gold = rng.randi_range(35, 45)
	else:
		d.hero_hp = mini(d.hero_max, d.hero_hp + BOSS_HEAL)
	d.gold += gold
	var captured := []
	for id in captured_ids:
		if not id in captured:
			captured.append(id)
	var relic_count := 0
	if kind == "elite":
		relic_count = 2
	elif kind == "boss":
		relic_count = 3
	d.pending_reward = {
		"kind": kind, "gold": gold,
		"cards": _pick_distinct(CardDb.reward_pool(d.klass), 3),
		"captured": captured,
		"relics": _pick_distinct(_unowned_relics(), relic_count),
	}
	d.state = "reward"


## Ta belöningen: index i varje lista, eller -1 för att hoppa över.
func take_reward(card_index: int, captured_index: int, relic_index: int) -> void:
	var r: Dictionary = d.pending_reward
	if card_index >= 0 and card_index < r.cards.size():
		d.deck.append(r.cards[card_index])
	if captured_index >= 0 and captured_index < r.captured.size():
		d.deck.append(r.captured[captured_index])
	if relic_index >= 0 and relic_index < r.relics.size():
		d.relics.append(r.relics[relic_index])
	d.pending_reward = {}
	_advance()


# --------------------------------------------------------------------------
# Händelse och hamn
# --------------------------------------------------------------------------

func event_def() -> Dictionary:
	return EVENTS[d.current.event]


## Utför ett val i händelsen och returnera en rad om vad som hände.
func event_choose(option_index: int) -> String:
	var note := ""
	match [d.current.event, option_index]:
		["vrakgods", 0]:
			var rare := _pick_distinct(CardDb.reward_pool(d.klass, true), 1)
			d.hero_hp = maxi(1, d.hero_hp - 6)
			d.deck.append(rare[0])
			note = "Du förlorar 6 liv och får %s." % CardDb.get_def(rare[0]).name
		["dimfyren", 0]:
			d.gold += 30
			note = "Du får 30 dukater."
		["dimfyren", 1]:
			var i: int = d.deck.find("muskot")
			if i >= 0:
				d.deck.remove_at(i)
				note = "En Musköt tas bort ur leken."
			else:
				note = "Leken har ingen Musköt kvar."
		_:
			note = "Du går vidare."
	_advance()
	return note


func port_buy_card(offer_index: int) -> String:
	var offer: Dictionary = d.current.offers.cards[offer_index]
	if offer.sold:
		return "Redan köpt."
	if d.gold < offer.price:
		return "För lite dukater."
	d.gold -= offer.price
	offer.sold = true
	d.deck.append(offer.id)
	return ""


func port_buy_relic() -> String:
	var offer: Dictionary = d.current.offers.relic
	if offer.is_empty() or offer.sold:
		return "Ingen relik till salu."
	if d.gold < offer.price:
		return "För lite dukater."
	d.gold -= offer.price
	offer.sold = true
	d.relics.append(offer.id)
	return ""


func port_remove(deck_index: int) -> String:
	if d.current.removed:
		return "Du har redan tagit bort ett kort här."
	if d.gold < PORT_REMOVE_PRICE:
		return "För lite dukater."
	if deck_index < 0 or deck_index >= d.deck.size() or d.deck.size() <= 5:
		return "Kortet kan inte tas bort."
	d.gold -= PORT_REMOVE_PRICE
	d.deck.remove_at(deck_index)
	d.current.removed = true
	return ""


## Vila läker och avslutar besöket i hamnen.
func port_rest() -> void:
	d.hero_hp = mini(d.hero_max, d.hero_hp + PORT_REST_HEAL)
	_advance()


func port_leave() -> void:
	_advance()


# --------------------------------------------------------------------------
# Sparning
# --------------------------------------------------------------------------

func to_text() -> String:
	d.rng_state = rng.state
	return var_to_str(d)


func from_text(text: String) -> bool:
	var parsed = str_to_var(text)
	if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("deck"):
		return false
	d = parsed
	rng.seed = d.seed
	rng.state = d.rng_state
	return true


# --------------------------------------------------------------------------
# Hjälpfunktioner
# --------------------------------------------------------------------------

func _advance() -> void:
	d.step += 1
	d.current = {}
	d.state = "won" if d.step >= ACT_STEPS.size() else "map"


func _pick_encounter(kind: String) -> String:
	var options: Array = Encounters.ACT1[kind].duplicate()
	var fresh := options.filter(func(id): return not id in d.used_encounters)
	var pool: Array = fresh if not fresh.is_empty() else options
	return pool[rng.randi_range(0, pool.size() - 1)]


func _pick_distinct(pool: Array, count: int) -> Array:
	var copy := pool.duplicate()
	var out := []
	while out.size() < count and not copy.is_empty():
		out.append(copy.pop_at(rng.randi_range(0, copy.size() - 1)))
	return out


func _unowned_relics() -> Array:
	return RELICS.keys().filter(func(id): return not id in d.relics)


func _port_offers() -> Dictionary:
	var cards := []
	for id in _pick_distinct(CardDb.reward_pool(d.klass), 3):
		var price := 90 if CardDb.get_def(id).get("rare", false) else rng.randi_range(40, 70)
		cards.append({"id": id, "price": price, "sold": false})
	var relic := {}
	var relics := _pick_distinct(_unowned_relics(), 1)
	if not relics.is_empty():
		relic = {"id": relics[0], "price": rng.randi_range(120, 180), "sold": false}
	return {"cards": cards, "relic": relic}
