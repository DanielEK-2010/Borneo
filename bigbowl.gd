extends Area2D

@export var skin_empty: Texture2D
@export var skin_quarter: Texture2D
@export var skin_half: Texture2D
@export var skin_full: Texture2D
@export var total_ingredients: int = 4
@export var ingredient_order: Array[String] = ["Tepung", "Bakingpowder", "Gulaaren", "Air"]

var ingredients_added: int = 0
var collected_ingredients: Array = []

@onready var bowl_sprite: Sprite2D = $"../Mainbowl"

var feedback_label: Label

func _ready():
	add_to_group("big_bowl")
	if bowl_sprite and skin_empty:
		bowl_sprite.texture = skin_empty
	_create_feedback_label()

func _create_feedback_label():
	feedback_label = Label.new()
	feedback_label.visible = false
	feedback_label.z_index = 20
	feedback_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	feedback_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	feedback_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	feedback_label.custom_minimum_size = Vector2(300, 60)
	feedback_label.add_theme_font_size_override("font_size", 22)
	feedback_label.add_theme_color_override("font_color", Color(1, 0.2, 0.2))

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0, 0, 0, 0.6)
	style.set_corner_radius_all(8)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	feedback_label.add_theme_stylebox_override("normal", style)
	add_child(feedback_label)

func _show_feedback(message: String):
	feedback_label.text = message
	feedback_label.visible = true

	var screen_size = get_viewport().get_visible_rect().size
	feedback_label.global_position = Vector2(
		screen_size.x / 2.0 - feedback_label.custom_minimum_size.x / 2.0,
		screen_size.y / 2.0 - feedback_label.custom_minimum_size.y / 2.0
	)

	var tween = create_tween()
	tween.tween_interval(1.5)
	tween.tween_callback(func(): feedback_label.visible = false)

func add_ingredient(ingredient_name: String) -> bool:
	if ingredient_name in collected_ingredients:
		_show_feedback("Sudah ditambahkan!")
		return false

	var expected = ingredient_order[ingredients_added]
	print("Dropped: '", ingredient_name, "' | Expected: '", expected, "'")

	if ingredient_name != expected:
		_show_feedback("Tambahkan " + expected + " dulu!")
		return false

	collected_ingredients.append(ingredient_name)
	ingredients_added += 1
	_update_skin()
	_play_drop_animation()
	_update_step_label()

	if ingredients_added >= total_ingredients:
		_on_recipe_complete()

	return true

func _update_step_label():
	var panel = get_tree().get_first_node_in_group("steps_panel")
	if panel == null:
		return

	var steps = [
		"Langkah 1: Masukkan Tepung Beras ke dalam mangkuk",
		"Langkah 2: Tambahkan Baking Powder & Garam",
		"Langkah 3: Masukkan Gula Aren",
		"Langkah 4: Tuangkan Air",
		"Selesai! Adonan sudah siap!"
	]

	var label = panel.get_node("StepsLabel")
	if label and ingredients_added < steps.size():
		label.text = steps[ingredients_added]

func _update_skin():
	if not bowl_sprite:
		return
	var ratio = float(ingredients_added) / float(total_ingredients)
	if ratio <= 0.0:
		bowl_sprite.texture = skin_empty
	elif ratio <= 0.33:
		bowl_sprite.texture = skin_quarter
	elif ratio <= 0.66:
		bowl_sprite.texture = skin_half
	else:
		bowl_sprite.texture = skin_full

func _play_drop_animation():
	var tween = create_tween()
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale * 1.08, 0.1)
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale, 0.15) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func _on_recipe_complete():
	print("Recipe complete!")
	await get_tree().create_timer(2.0).timeout
	var transition = get_tree().get_first_node_in_group("transition")
	if transition:
		transition.slide_to_scene("res://MixingScene.tscn")
