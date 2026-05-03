extends Node2D

@export var pan_empty: Texture2D
@export var pan_one: Texture2D
@export var pan_two: Texture2D
@export var pan_three: Texture2D
@export var pan_half_cooked: Texture2D
@export var pan_cooked: Texture2D
@export var bowl_cursor_texture: Texture2D
@export var cook_time_half: float = 3.0
@export var cook_time_full: float = 6.0
@export var max_pours: int = 3

var pour_count: int = 0
var is_holding_bowl: bool = true
var cooking_started: bool = false
var is_half_cooked: bool = false
var is_cooked: bool = false
var cook_elapsed: float = 0.0
var base_scale: Vector2

@onready var pan = $Mainpan
@onready var mouse_bowl = $MouseBowl
@onready var steps_label = $Stepspanel/PanelContainer/StepsLabel

func _ready():
	var overlay = get_node("SceneTransition/ColorRect")
	overlay.color = Color(0, 0, 0, 1)
	var tween = create_tween()
	tween.tween_property(overlay, "color", Color(0, 0, 0, 0), 0.5)

	if pan_empty:
		pan.texture = pan_empty

	base_scale = pan.scale

	if bowl_cursor_texture:
		mouse_bowl.texture = bowl_cursor_texture
	mouse_bowl.visible = true
	mouse_bowl.z_index = 10

	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

	steps_label.text = "Tuangkan adonan ke dalam wajan!"

func _process(delta):
	if is_holding_bowl:
		mouse_bowl.global_position = get_global_mouse_position()

	if cooking_started and not is_cooked:
		cook_elapsed += delta
		if not is_half_cooked and cook_elapsed >= cook_time_half:
			_on_half_cooked()
		elif is_half_cooked and cook_elapsed >= cook_time_full:
			_on_fully_cooked()

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT and is_holding_bowl:
			_try_pour()
		if event.button_index == MOUSE_BUTTON_RIGHT and is_holding_bowl and pour_count >= 1:
			_stop_holding_bowl()
			_start_cooking()

func _try_pour():
	var local = pan.to_local(get_global_mouse_position())
	if not pan.get_rect().has_point(local):
		return

	pour_count += 1

	match pour_count:
		1:
			if pan_one:
				pan.texture = pan_one
			steps_label.text = "Bagus! Tuang lagi atau klik kanan untuk mulai masak!"
		2:
			if pan_two:
				pan.texture = pan_two
			steps_label.text = "Dua adonan! Satu lagi atau klik kanan untuk mulai masak!"
		3:
			if pan_three:
				pan.texture = pan_three
			steps_label.text = "Penuh! Sekarang tunggu hingga matang..."

	var tween = create_tween()
	tween.tween_property(mouse_bowl, "scale", mouse_bowl.scale * 0.8, 0.1)
	tween.tween_property(mouse_bowl, "scale", mouse_bowl.scale, 0.1)

	if pour_count >= max_pours:
		_stop_holding_bowl()
		_start_cooking()

func _stop_holding_bowl():
	is_holding_bowl = false
	var tween = create_tween()
	tween.tween_property(mouse_bowl, "modulate", Color(1, 1, 1, 0), 0.3)
	tween.tween_callback(func():
		mouse_bowl.visible = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	)

func _start_cooking():
	cooking_started = true
	cook_elapsed = 0.0
	steps_label.text = "Tunggu adonan matang..."

func _on_half_cooked():
	is_half_cooked = true
	if pan_half_cooked:
		pan.texture = pan_half_cooked
	steps_label.text = "Setengah matang! Sebentar lagi..."

	var tween = create_tween()
	tween.tween_property(pan, "modulate", Color(1.2, 1.1, 0.9), 0.3)
	tween.tween_property(pan, "modulate", Color(1, 1, 1), 0.3)

func _on_fully_cooked():
	is_cooked = true
	cooking_started = false
	if pan_cooked:
		pan.texture = pan_cooked
	steps_label.text = "Matang! Tumpi sudah siap!"

	var tween = create_tween()
	tween.tween_property(pan, "scale", base_scale * 1.1, 0.15)
	tween.tween_property(pan, "scale", base_scale, 0.2) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)

	await get_tree().create_timer(2.0).timeout

	var transition = get_tree().get_first_node_in_group("transition")
	if transition:
		transition.slide_to_scene("res://FinalScene.tscn")
