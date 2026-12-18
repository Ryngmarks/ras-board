extends RefCounted
## Byggblock för gråbox-UI:t: färger, paneler, etiketter, knappar och kort.
##
## Allt byggs i kod så att skärmarna kan ritas om från spelets data efter
## varje drag. Riktig grafik ersätter senare bara det som byggs här.

const CardDb = preload("res://core/cards.gd")

const BG := Color(0.11, 0.12, 0.14)
const PANEL := Color(0.17, 0.19, 0.22)
const PANEL_EDGE := Color(0.29, 0.32, 0.36)
const TEXT := Color(0.93, 0.93, 0.9)
const MUTED := Color(0.62, 0.64, 0.68)
const FAINT := Color(0.4, 0.42, 0.46)
const GOLD := Color(0.88, 0.7, 0.3)
const RED := Color(0.9, 0.36, 0.33)
const GREEN := Color(0.47, 0.8, 0.47)
const BLUE := Color(0.36, 0.64, 0.9)
const ATK := Color(0.96, 0.64, 0.32)
const HILITE := Color(0.99, 0.86, 0.35)
const LIGHT := Color(1.0, 0.78, 0.25)
const ENEMY_BG := Color(0.27, 0.16, 0.18)
const ENEMY_EDGE := Color(0.56, 0.28, 0.31)
const PLAYER_BG := Color(0.14, 0.22, 0.29)
const PLAYER_EDGE := Color(0.31, 0.51, 0.67)
const CARD_BG := Color(0.24, 0.22, 0.18)
const CARD_EDGE := Color(0.5, 0.44, 0.31)
const EMPTY_BG := Color(0.14, 0.15, 0.17)


## Hur mycket plats en notch upptill och hemlisten nedtill tar, i spelets pixlar.
## Gäller bara mobiler; på datorn är det alltid noll.
static func safe_insets(vp: Viewport) -> Vector2i:
	if vp == null or not OS.has_feature("mobile"):
		return Vector2i.ZERO
	var screen := DisplayServer.screen_get_size()
	if screen.y <= 0:
		return Vector2i.ZERO
	var safe := DisplayServer.get_display_safe_area()
	var scale := vp.get_visible_rect().size.y / float(screen.y)
	var top := int(safe.position.y * scale)
	var bottom := int((screen.y - safe.end.y) * scale)
	return Vector2i(maxi(0, top), maxi(0, bottom))


static func style(bg: Color, edge: Color = Color.TRANSPARENT, width: int = 0,
		radius: int = 6, pad: int = 6) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = edge
	sb.set_border_width_all(width)
	sb.set_corner_radius_all(radius)
	sb.set_content_margin_all(pad)
	return sb


static func panel(bg: Color, edge: Color = Color.TRANSPARENT, width: int = 0,
		radius: int = 6, pad: int = 6) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", style(bg, edge, width, radius, pad))
	return p


## En panel som går att trycka på. `on_tap` anropas när fingret släpps över panelen.
static func tappable(bg: Color, edge: Color, width: int, on_tap: Callable,
		radius: int = 6, pad: int = 6) -> PanelContainer:
	var p := panel(bg, edge, width, radius, pad)
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	p.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT \
				and not ev.pressed and Rect2(Vector2.ZERO, p.size).has_point(ev.position) \
				and on_tap.is_valid():
			on_tap.call())
	return p


static func label(text: String, size: int = 14, color: Color = TEXT,
		align: HorizontalAlignment = HORIZONTAL_ALIGNMENT_LEFT, wrap: bool = false) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = align
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 10
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


static func vbox(sep: int = 4) -> VBoxContainer:
	var b := VBoxContainer.new()
	b.add_theme_constant_override("separation", sep)
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return b


static func hbox(sep: int = 4) -> HBoxContainer:
	var b := HBoxContainer.new()
	b.add_theme_constant_override("separation", sep)
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return b


static func spacer() -> Control:
	var c := Control.new()
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_EXPAND_FILL
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c


static func button(text: String, on_press: Callable, size: int = 16,
		primary: bool = false) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_size_override("font_size", size)
	var base := Color(0.55, 0.4, 0.14) if primary else Color(0.25, 0.28, 0.32)
	var edge := base.lightened(0.3)
	b.add_theme_stylebox_override("normal", style(base, edge, 1, 8, 9))
	b.add_theme_stylebox_override("hover", style(base.lightened(0.08), edge, 1, 8, 9))
	b.add_theme_stylebox_override("pressed", style(base.darkened(0.25), edge, 1, 8, 9))
	b.add_theme_stylebox_override("disabled", style(Color(0.19, 0.2, 0.22), Color(0.26, 0.27, 0.3), 1, 8, 9))
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.add_theme_color_override("font_color", TEXT)
	b.add_theme_color_override("font_hover_color", TEXT)
	b.add_theme_color_override("font_pressed_color", TEXT)
	b.add_theme_color_override("font_disabled_color", FAINT)
	b.pressed.connect(on_press)
	return b


## Liv- eller mätarstapel.
static func bar(value: int, max_value: int, fill: Color, height: int = 6) -> ProgressBar:
	var pb := ProgressBar.new()
	pb.min_value = 0
	pb.max_value = maxi(1, max_value)
	pb.value = clampi(value, 0, max_value)
	pb.show_percentage = false
	pb.custom_minimum_size.y = height
	pb.add_theme_stylebox_override("background", style(Color(0.08, 0.08, 0.1), Color.TRANSPARENT, 0, 3, 0))
	pb.add_theme_stylebox_override("fill", style(fill, Color.TRANSPARENT, 0, 3, 0))
	pb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return pb


## "Enhet · Snabb · Bred" eller "Order".
static func type_line(id: String) -> String:
	var d := CardDb.get_def(id)
	var parts := ["Enhet" if d.type == "unit" else "Order"]
	for kw in d.get("keywords", []):
		parts.append(CardDb.KEYWORD_NAMES.get(kw, kw))
	return " · ".join(parts)


## Anfall och liv sida vid sida, anfall i orange och liv i grönt (rött om skadad).
static func stats(attack: int, health: int, max_health: int, size: int = 15) -> HBoxContainer:
	var row := hbox(2)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_child(label(str(attack), size, ATK))
	row.add_child(label("/", size, FAINT))
	row.add_child(label(str(health), size, RED if health < max_health else GREEN))
	return row


## Kortets framsida. `big` visar regeltexten, annars bara namn, typ och värden.
static func card_face(id: String, big: bool, captured: bool = false,
		affordable: bool = true) -> VBoxContainer:
	var d := CardDb.get_def(id)
	var col := vbox(2 if not big else 4)
	var top := hbox(4)
	var cost := panel(BLUE.darkened(0.35) if affordable else Color(0.3, 0.3, 0.32),
			Color.TRANSPARENT, 0, 9, 0)
	cost.custom_minimum_size = Vector2(20, 20) if not big else Vector2(24, 24)
	cost.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cost.add_child(label(str(d.cost), 13 if not big else 15, TEXT if affordable else MUTED,
			HORIZONTAL_ALIGNMENT_CENTER))
	top.add_child(cost)
	if captured:
		top.add_child(label("Byte", 10 if not big else 12, GOLD))
	elif d.get("rare", false):
		top.add_child(label("Sällsynt", 10 if not big else 12, GOLD))
	col.add_child(top)
	col.add_child(label(d.name, 11 if not big else 15, TEXT, HORIZONTAL_ALIGNMENT_LEFT, true))
	col.add_child(label(type_line(id), 9 if not big else 11, MUTED, HORIZONTAL_ALIGNMENT_LEFT, true))
	if big and d.get("text", "") != "":
		col.add_child(label(d.text, 12, TEXT.darkened(0.1), HORIZONTAL_ALIGNMENT_LEFT, true))
	col.add_child(spacer())
	if d.type == "unit":
		col.add_child(stats(d.attack, d.health, d.health, 14 if not big else 17))
	return col


## Ett helt kort i en panel, med fast storlek. Används i belöning, hamn och leklista.
static func card_panel(id: String, on_tap: Callable, selected: bool = false,
		captured: bool = false) -> PanelContainer:
	var edge := HILITE if selected else (GOLD if captured else CARD_EDGE)
	var p := tappable(CARD_BG, edge, 3 if selected else 1, on_tap, 8, 7)
	p.custom_minimum_size = Vector2(112, 156)
	p.add_child(card_face(id, true, captured))
	return p
