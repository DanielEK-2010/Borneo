extends Node2D

@export var display_time: float = 4.0
@export var product_scale: Vector2 = Vector2(0.2, 0.2)

@onready var final_product = $FinalProduct
@onready var steps_label = $Stepspanel/PanelContainer/StepsLabel

var _transitioning := false

func _ready():
	var overlay = get_node("SceneTransition/ColorRect")
	overlay.color = Color(0, 0, 0, 1)
	create_tween().tween_property(overlay, "color", Color(0, 0, 0, 0), 0.5)

	final_product.scale = Vector2.ZERO
	final_product.modulate = Color(1, 1, 1, 0)
	steps_label.text = ""

	await get_tree().create_timer(0.6).timeout
	_animate_product_in()

func _animate_product_in():
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(final_product, "scale", product_scale, 0.6) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(final_product, "modulate", Color(1, 1, 1, 1), 0.3)
	await tween.finished

	steps_label.text = "Selamat! Tumpi siap disajikan!!"
	_start_float_animation()

	await get_tree().create_timer(display_time).timeout
	_transition_out()

func _start_float_animation():
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(final_product, "position",
		final_product.position + Vector2(0, -15), 1.0) \
		.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(final_product, "position",
		final_product.position, 1.0) \
		.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)

func _transition_out():
	if _transitioning:
		return
	_transitioning = true

	Global2.returning_from_minigame = true
	var transition = get_tree().get_first_node_in_group("transition")
	if transition:
		transition.slide_to_scene("res://Scene 8.tscn")
	else:
		get_tree().change_scene_to_file("res://Scene 8.tscn")
