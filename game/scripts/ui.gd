class_name UI
## Shared theme, widgets and safe-area handling.

const ACCENT := Color("ffb627")
const INK := Color("101820")
const PANEL := Color(0.063, 0.094, 0.125, 0.9)


static func box(color: Color, radius := 14, border := Color.TRANSPARENT) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = color
	s.set_corner_radius_all(radius)
	s.set_content_margin_all(14)
	s.content_margin_top = 10
	s.content_margin_bottom = 10
	if border.a > 0.0:
		s.border_color = border
		s.set_border_width_all(3)
	return s


static func theme() -> Theme:
	var t := Theme.new()
	t.default_font_size = 22
	for type: String in ["Button", "CheckButton", "OptionButton"]:
		t.set_stylebox("normal", type, box(Color("233241")))
		t.set_stylebox("hover", type, box(Color("2e4256")))
		t.set_stylebox("pressed", type, box(Color("39536b")))
		t.set_stylebox("disabled", type, box(Color("1a232c")))
		t.set_stylebox("focus", type, box(Color.TRANSPARENT, 14, ACCENT))
		t.set_color("font_color", type, Color.WHITE)
	t.set_stylebox("panel", "PanelContainer", box(PANEL, 18))
	return t


static func button(text: String, action: Callable, primary := false) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(220, 60)
	if primary:
		b.add_theme_stylebox_override("normal", box(ACCENT))
		b.add_theme_stylebox_override("hover", box(ACCENT.lightened(0.15)))
		b.add_theme_stylebox_override("pressed", box(ACCENT.darkened(0.15)))
		for c: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
			b.add_theme_color_override(c, INK)
	b.pressed.connect(action)
	return b


static func label(text: String, size := 22, color := Color.WHITE, wrap := false) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


## Insets (left, top, right, bottom) in UI units that avoid cutouts and rounded corners.
static func safe_insets(node: CanvasItem) -> Vector4:
	var minimum := 16.0
	if not OS.has_feature("mobile"):
		return Vector4(minimum, minimum, minimum, minimum)
	var window := Vector2(DisplayServer.window_get_size())
	var safe := Rect2(DisplayServer.get_display_safe_area())
	if window.x <= 0 or window.y <= 0:
		return Vector4(minimum, minimum, minimum, minimum)
	var scale := node.get_viewport_rect().size / window
	return Vector4(
			maxf(safe.position.x * scale.x, minimum),
			maxf(safe.position.y * scale.y, minimum),
			maxf((window.x - safe.end.x) * scale.x, minimum),
			maxf((window.y - safe.end.y) * scale.y, minimum))
