extends RefCounted
## Fiendemöten som data: ledare, kö i band och ledarförmåga.
##
## Kön skrivs som band. Varje band blandas för sig, så tidiga kort kommer först
## och starkare kort längre bak, men ordningen varierar mellan försök.
## Ett kort i kön skrivs [kort-id, fil]; fil -1 betyder att kortet är en order.
## Filerna räknas 0–3 i koden och visas som fil 1–4 i spelet.

const ENCOUNTERS := {
	"dimpatrullen": {
		"name": "Dimpatrullen", "kind": "normal", "leader": "Patrullchefen", "hp": 14,
		"per_turn": 2,
		"bands": [
			[["dimvakt", 1], ["dimvakt", 2], ["dimtral", 0], ["harpunerare", 3]],
			[["dimkrake", 0], ["signalflagga", -1], ["dimtral", 2]],
		],
		"ability": {"kind": "spawn", "card": "dimtral", "every": 3, "text": "Dimtrål"},
	},
	"dimskarven": {
		"name": "Dimskarven", "kind": "normal", "leader": "Skarvmor", "hp": 16,
		"per_turn": 2,
		"bands": [
			[["dimrocka", 1], ["harpunerare", 2], ["dimtral", 0], ["dimtral", 3]],
			[["dimsangerska", 3], ["dimkrake", 1], ["signalflagga", -1]],
		],
		"ability": {"kind": "heal_all1", "every": 3, "text": "Alla fiender +1 liv"},
	},
	"dimkaptenen": {
		"name": "Dimkaptenen", "kind": "elite", "leader": "Dimkaptenen", "hp": 28,
		"per_turn": 2, "rule": "new_enemy_shield",
		"rule_text": "Nya fiendeenheter har Sköld.",
		"bands": [
			[["dimvakt", 1], ["dimtral", 0], ["harpunerare", 3]],
			[["dimrocka", 2], ["dimsangerska", 0], ["harpunerare", 1]],
			[["dimkrake", 2], ["signalflagga", -1], ["dimvakt", 3], ["dimkrake", 0]],
		],
		"ability": {"kind": "spawn", "card": "dimtral", "every": 3, "text": "Dimtrål"},
	},
	"fyrvaktaren": {
		"name": "Fyrvaktaren", "kind": "boss", "leader": "Fyrvaktaren", "hp": 50,
		"per_turn": 2, "no_exhaust_win": true,
		"bands": [
			[["dimtral", 0], ["dimvakt", 1], ["harpunerare", 2], ["dimtral", 3]],
			[["dimrocka", 1], ["dimsangerska", 2], ["harpunerare", 0], ["dimvakt", 3]],
			[["dimkrake", 1], ["signalflagga", -1], ["dimrocka", 2], ["harpunerare", 3]],
		],
		"ability": {"kind": "fyrljus", "every": 3, "text": "Fyrljus"},
		"phase2_at": 25,
		"phase2_cards": [
			["fyrvakt", 1], ["fyrvakt", 2], ["dimkrake", 0],
			["harpunerare", 3], ["harpunerare", 1], ["dimtral", 2],
		],
	},
}

## Vilka möten som kan dyka upp i akt 1.
const ACT1 := {
	"normal": ["dimpatrullen", "dimskarven"],
	"elite": ["dimkaptenen"],
	"boss": ["fyrvaktaren"],
}


static func get_def(id: String) -> Dictionary:
	return ENCOUNTERS[id]
