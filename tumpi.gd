extends Area2D

@export var item_name: String = "Tumpi"
@export var item_description: String = "Yummy"
@export var item_texture: Texture2D

signal item_interacted(item_name, description, texture)

var player_nearby: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	print("TUMPI body entered: ", body.name, " in player group: ", body.is_in_group("player"))
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false

func _unhandled_input(event):
	if event.is_action_pressed("Interact"):
		print("Interact pressed! player_nearby: ", player_nearby)
	if player_nearby and event.is_action_pressed("Interact"):
		print("emitting!")
		emit_signal("item_interacted", item_name, item_description, item_texture)
