extends Node2D

@export var total_stirs: int = 20
@export var skin_half_mixed: Texture2D
@export var skin_full_mixed: Texture2D

var stir_count: int = 0
var is_mouse_over_bowl: bool = false
var last_mouse_pos: Vector2 = Vector2.ZERO
var mouse_held: bool = false
var last_side: int = 0
var min_move_distance: float = 30.0
var skin_changed_half: bool = false
var base_rotation: float = 0.0

@onready var bowl = $Mainbowl
@onready var progress = $MixProgress
@onready var steps_label = $Stepspanel/PanelContainer/StepsLabel

func _ready():
	base_rotation = bowl.rotation


	var overlay = get_node("SceneTransition/ColorRect")
	overlay.color = Color(0, 0, 0, 1)
	var tween = create_tween()
	tween.tween_property(overlay, "color", Color(0, 0, 0, 0), 0.5)

	var bar_style = StyleBoxFlat.new()
	bar_style.bg_color = Color(0.55, 0.35, 0.15)
	bar_style.set_corner_radius_all(10)
	progress.add_theme_stylebox_override("fill", bar_style)

	var bg_style = StyleBoxFlat.new()
	bg_style.bg_color = Color(0.15, 0.1, 0.05)
	bg_style.set_corner_radius_all(10)
	progress.add_theme_stylebox_override("background", bg_style)

	progress.max_value = total_stirs
	progress.value = 0
	progress.show_percentage = false

	steps_label.text = "Aduk adonan dengan mouse sampai rata!"

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			mouse_held = event.pressed
			if not mouse_held:
				last_side = 0

func _process(_delta):
	if not mouse_held:
		return

	var mouse_pos = get_global_mouse_position()
	var local = bowl.to_local(mouse_pos)
	var bowl_rect = bowl.get_rect()
	is_mouse_over_bowl = bowl_rect.has_point(local)

	if not is_mouse_over_bowl:
		last_side = 0
		last_mouse_pos = mouse_pos
		return

	if last_mouse_pos != Vector2.ZERO:
		var dist = mouse_pos.distance_to(last_mouse_pos)
		if dist > min_move_distance:
			var bowl_center = bowl.global_position
			var current_side = 1 if mouse_pos.x > bowl_center.x else -1
			if last_side != 0 and current_side != last_side:
				_add_stir()
			last_side = current_side

	last_mouse_pos = mouse_pos

func _add_stir():
	if stir_count >= total_stirs:
		return

	stir_count += 1
	progress.value = stir_count

	if stir_count == 10 and not skin_changed_half:
		skin_changed_half = true
		if skin_half_mixed:
			bowl.texture = skin_half_mixed
		steps_label.text = "Setengah jalan! Adonan mulai rata..."
	elif stir_count == int(total_stirs * 0.25):
		steps_label.text = "Bagus! Terus aduk..."
	elif stir_count == int(total_stirs * 0.75):
		steps_label.text = "Hampir selesai! Aduk terus!"

	_play_stir_animation()

	if stir_count >= total_stirs:
		_on_mixing_complete()

func _play_stir_animation():
	var tween = create_tween()
	tween.tween_property(bowl, "rotation", base_rotation + 0.05, 0.05)
	tween.tween_property(bowl, "rotation", base_rotation - 0.05, 0.05)
	tween.tween_property(bowl, "rotation", base_rotation, 0.05)

func _on_mixing_complete():
	if skin_full_mixed:
		bowl.texture = skin_full_mixed

	steps_label.text = "Adonan sudah rata! Siap untuk digoreng!"

	var tween = create_tween()
	tween.tween_property(bowl, "scale", bowl.scale * 1.15, 0.15)
	tween.tween_property(bowl, "scale", bowl.scale, 0.2) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)

	await get_tree().create_timer(2.0).timeout

	var transition = get_tree().get_first_node_in_group("transition")
	if transition:
		transition.slide_to_scene("res://Goreng.tscn")
