extends RefCounted
## Alla kort i prototypen, som data.
##
## Ett kort skrivs alltid från ägarens håll, så samma kort fungerar för fienden
## och för spelaren när kortet har kapats. Effekterna är namn som combat.gd
## tolkar; nya kort kräver bara en rad här så länge effekten redan finns.
##
## Nyckelord: snabb, bred, skold, tung, last.

const CARDS := {
	# --- Grundkort (startleken) ---
	"matros": {
		"name": "Matros", "klass": "neutral", "cost": 2, "type": "unit",
		"attack": 2, "health": 2, "text": "",
	},
	"muskot": {
		"name": "Musköt", "klass": "neutral", "cost": 1, "type": "order",
		"target": "enemy_unit", "effect": "damage1", "text": "1 skada på en enhet.",
	},
	"skyddsplanka": {
		"name": "Skyddsplanka", "klass": "neutral", "cost": 1, "type": "order",
		"target": "own_unit", "effect": "give_shield", "text": "En egen enhet får Sköld.",
	},
	"hamnvakt": {
		"name": "Hamnvakt", "klass": "neutral", "cost": 3, "type": "unit",
		"attack": 2, "health": 5, "keywords": ["bred"], "reward": true, "text": "Bred.",
	},

	# --- Kaparen ---
	"dacksratta": {
		"name": "Däcksråtta", "klass": "kaparen", "cost": 1, "type": "unit",
		"attack": 1, "health": 2, "keywords": ["snabb"], "text": "Snabb.",
	},
	"kanonsalva": {
		"name": "Kanonsalva", "klass": "kaparen", "cost": 2, "type": "order",
		"target": "enemy_unit", "effect": "kanonsalva",
		"text": "2 skada på en enhet. Är filen sedan öppen tar ledaren 2 skada.",
	},
	"antringsgast": {
		"name": "Äntringsgast", "klass": "kaparen", "cost": 3, "type": "unit",
		"attack": 3, "health": 3, "on_leader_hit": "free_kapa",
		"text": "Äntra: nästa Kapa denna strid kostar 0.",
	},
	"plundrare": {
		"name": "Plundrare", "klass": "kaparen", "cost": 2, "type": "unit",
		"attack": 2, "health": 1, "keywords": ["snabb"], "on_leader_hit": "draw1",
		"text": "Snabb. Äntra: dra ett kort.",
	},
	"skeppskatt": {
		"name": "Skeppskatt", "klass": "kaparen", "cost": 2, "type": "unit",
		"attack": 1, "health": 3, "aura": "neighbor_attack1",
		"text": "Granne: enheter bredvid får +1 anfall.",
	},
	"bredsida": {
		"name": "Bredsida", "klass": "kaparen", "cost": 3, "type": "order",
		"target": "none", "effect": "damage_all1", "text": "1 skada på varje fiendeenhet.",
	},
	"kolhala": {
		"name": "Kölhala", "klass": "kaparen", "cost": 4, "type": "order",
		"target": "enemy_unit", "effect": "destroy", "rare": true,
		"text": "Förstör en fiendeenhet.",
	},
	"vrede": {
		"name": "Kaparkapten Vrede", "klass": "kaparen", "cost": 5, "type": "unit",
		"attack": 4, "health": 5, "on_play": "buff_captured", "rare": true,
		"text": "Inträde: dina kapade enheter får +1/+1.",
	},

	# --- Fiender: Dimflottan ---
	"dimvakt": {
		"name": "Dimvakt", "klass": "fiende", "cost": 2, "type": "unit",
		"attack": 2, "health": 3, "keywords": ["bred"], "on_capture": "gain_mana1",
		"text": "Bred. Byte: få 1 mana.",
	},
	"harpunerare": {
		"name": "Harpunerare", "klass": "fiende", "cost": 2, "type": "unit",
		"attack": 3, "health": 1, "text": "",
	},
	"dimtral": {
		"name": "Dimtrål", "klass": "fiende", "cost": 1, "type": "unit",
		"attack": 1, "health": 1, "text": "",
	},
	"signalflagga": {
		"name": "Signalflagga", "klass": "fiende", "cost": 2, "type": "order",
		"target": "none", "effect": "buff_board1", "text": "Dina enheter på brädet får +1 anfall.",
	},
	"dimkrake": {
		"name": "Dimkrake", "klass": "fiende", "cost": 6, "type": "unit",
		"attack": 6, "health": 6, "keywords": ["tung"], "on_play": "damage_opposite2",
		"text": "Tung. Inträde: 2 skada på enheten mittemot.",
	},
	"dimrocka": {
		"name": "Dimrocka", "klass": "fiende", "cost": 3, "type": "unit",
		"attack": 2, "health": 4, "keywords": ["skold"], "text": "Sköld.",
	},
	"dimsangerska": {
		"name": "Dimsångerska", "klass": "fiende", "cost": 3, "type": "unit",
		"attack": 1, "health": 3, "on_play": "heal_self3",
		"text": "Inträde: din ledare eller hjälte får 3 liv.",
	},
	"fyrvakt": {
		"name": "Fyrvakt", "klass": "boss", "cost": 4, "type": "unit",
		"attack": 3, "health": 5, "keywords": ["bred", "last"], "text": "Låst. Bred.",
	},
}

const KEYWORD_NAMES := {
	"snabb": "Snabb", "bred": "Bred", "skold": "Sköld", "tung": "Tung", "last": "Låst",
}


static func get_def(id: String) -> Dictionary:
	return CARDS[id]


static func has(id: String) -> bool:
	return CARDS.has(id)


static func keywords(id: String) -> Array:
	return CARDS[id].get("keywords", [])


## Kort som kan erbjudas som belöning för en klass.
static func reward_pool(klass: String, rare_only: bool = false) -> Array:
	var out := []
	for id in CARDS:
		var c: Dictionary = CARDS[id]
		var fits: bool = c["klass"] == klass or (c["klass"] == "neutral" and c.get("reward", false))
		if fits and (not rare_only or c.get("rare", false)):
			out.append(id)
	return out


## Kort text för listor: "Dimkrake 6/6" eller "Kanonsalva (order)".
static func short_label(id: String) -> String:
	var c: Dictionary = CARDS[id]
	if c["type"] == "unit":
		return "%s %d/%d" % [c["name"], c["attack"], c["health"]]
	return "%s (order)" % c["name"]
