extends Area2D

@export var skin_empty: Texture2D
@export var skin_quarter: Texture2D
@export var skin_half: Texture2D
@export var skin_full: Texture2D
@export var total_ingredients: int = 4

var ingredients_added: int = 0
var collected_ingredients: Array = []

@onready var bowl_sprite: Sprite2D = $"../Bowl1thing1"

func _ready():
	add_to_group("big_bowl")
	if bowl_sprite and skin_empty:
		bowl_sprite.texture = skin_empty

func add_ingredient(ingredient_name: String):
	if ingredient_name in collected_ingredients:
		return
	collected_ingredients.append(ingredient_name)
	ingredients_added += 1
	_update_skin()
	_play_drop_animation()
	if ingredients_added >= total_ingredients:
		_on_recipe_complete()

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
	# Quick bounce scale when ingredient is added
	var tween = create_tween()
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale * 1.08, 0.1)
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale, 0.15)\
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func _on_recipe_complete():
	print("Recipe complete!")
	# Animate a little celebration
	var tween = create_tween()
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale * 1.2, 0.15)
	tween.tween_property(bowl_sprite, "scale", bowl_sprite.scale, 0.2)\
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	# TODO: load your next scene or trigger win condition here
	# get_tree().change_scene_to_file("res://YourNextScene.tscn")
