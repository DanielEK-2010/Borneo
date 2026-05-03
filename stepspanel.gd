extends PanelContainer

func _ready():
	add_to_group("steps_panel")
	custom_minimum_size = Vector2(900, 80)

	var screen_w = get_viewport().get_visible_rect().size.x
	position = Vector2(screen_w / 2.0 - 450, 20)

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.29, 0.17, 0.08)
	style.border_color = Color(0.55, 0.35, 0.15)
	style.set_border_width_all(4)
	style.set_corner_radius_all(12)
	style.content_margin_left = 20
	style.content_margin_right = 20
	style.content_margin_top = 10
	style.content_margin_bottom = 10
	add_theme_stylebox_override("panel", style)
	_set_step_text()

func _set_step_text():
	var label = $StepsLabel
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 26)
	label.add_theme_color_override("font_color", Color(1, 0.92, 0.75))
	label.text = "Langkah 1: Masukkan Tepung Beras ke dalam mangkuk"
