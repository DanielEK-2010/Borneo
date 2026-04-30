extends Sprite2D

@export var ingredient_name: String = "Ingredient"
@export var empty_texture: Texture2D

var is_empty: bool = false
var dragging: bool = false
var drag_offset: Vector2
var original_position: Vector2
var tooltip: Label

func _ready():
	original_position = global_position
	_create_tooltip()
	set_process(true)

func _create_tooltip():
	tooltip = Label.new()
	tooltip.text = ingredient_name
	tooltip.visible = false
	tooltip.z_index = 10

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.15, 0.1, 0.05, 0.88)
	style.set_corner_radius_all(6)
	style.content_margin_left = 10
	style.content_margin_right = 10
	style.content_margin_top = 4
	style.content_margin_bottom = 4

	tooltip.add_theme_stylebox_override("normal", style)
	tooltip.add_theme_color_override("font_color", Color(1, 0.95, 0.8))
	tooltip.add_theme_font_size_override("font_size", 16)
	tooltip.position = Vector2(-40, -70)
	add_child(tooltip)

func _input_event(_viewport, event, _shape_idx):
	if is_empty:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			dragging = true
			drag_offset = get_global_mouse_position() - global_position
			tooltip.visible = false
			z_index = 10  # float above other bowls while dragging

func _process(_delta):
	if dragging:
		global_position = get_global_mouse_position() - drag_offset

func _input(event):
	if dragging and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			dragging = false
			z_index = 0
			_on_drop()

func _mouse_enter():
	if not is_empty and not dragging:
		tooltip.visible = true

func _mouse_exit():
	tooltip.visible = false

func _on_drop():
	var big_bowl = get_tree().get_first_node_in_group("big_bowl")
	if big_bowl == null:
		global_position = original_position
		return

	# Check if dropped inside the big bowl's collision area
	var local_pos = big_bowl.to_local(global_position)
	var shape = big_bowl.get_node("CollisionShape2D")
	if shape and shape.shape.get_rect().has_point(local_pos):
		big_bowl.add_ingredient(ingredient_name)
		_set_empty()
	else:
		# Snap back with a tween
		var tween = create_tween()
		tween.tween_property(self, "global_position", original_position, 0.2)\
			.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func _set_empty():
	is_empty = true
	if empty_texture:
		texture = empty_texture
	modulate = Color(1, 1, 1, 0.4)  # fade out if no empty texture assigned
	global_position = original_position
	tooltip.visible = false
