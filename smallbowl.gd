extends Area2D

@export var ingredient_name: String = "Ingredient"
@export var full_texture: Texture2D
@export var empty_texture: Texture2D

var is_empty: bool = false
var dragging: bool = false
var drag_offset: Vector2
var original_position: Vector2
var tooltip: Label

@onready var bowl_sprite: Sprite2D = $Sprite2D

func _ready():
	original_position = global_position
	input_pickable = true
	if full_texture:
		bowl_sprite.texture = full_texture
	_create_tooltip()
	mouse_entered.connect(_mouse_enter)
	mouse_exited.connect(_mouse_exit)
	input_event.connect(_on_input_event)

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
	tooltip.add_theme_font_size_override("font_size", 64)  # ← bigger text
	tooltip.position = Vector2(-40, -90)                   # ← moved up a bit
	add_child(tooltip)

func _on_input_event(_viewport, event, _shape_idx):
	if is_empty:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			dragging = true
			drag_offset = get_global_mouse_position() - global_position
			tooltip.visible = false
			z_index = 10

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
		_snap_back()
		return

	var local_pos = big_bowl.to_local(global_position)
	var shape = big_bowl.get_node("CollisionShape2D")

	if shape and shape.shape.get_rect().has_point(local_pos):
		var accepted: bool = big_bowl.add_ingredient(ingredient_name)
		if accepted:
			_set_empty()
		else:
			_snap_back()
	else:
		_snap_back()

func _snap_back():
	dragging = false
	var tween = create_tween()
	tween.tween_property(self, "global_position", original_position, 0.25) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func _set_empty():
	is_empty = true
	if empty_texture:
		bowl_sprite.texture = empty_texture
	else:
		modulate = Color(1, 1, 1, 0.4)
	global_position = original_position
	tooltip.visible = false
