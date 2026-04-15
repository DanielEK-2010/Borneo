extends Area2D

@export var item_name: String = "Manok Pansoh"
@export var item_description: String = "Bambu Ayam"
@export var item_texture: Texture2D

signal item_interacted(name, description, texture)

var player_nearby: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	print("body entered: ", body.name)
	if body == get_tree().get_first_node_in_group("player"):
		player_nearby = true
		print("player nearby!")

func _on_body_exited(body):
	if body == get_tree().get_first_node_in_group("player"):
		player_nearby = false

func _unhandled_input(event):
	if event.is_action_pressed("Interact"):
		print("E pressed! player_nearby: ", player_nearby)
	if player_nearby and event.is_action_pressed("Interact"):
		print("emitting signal!")
		emit_signal("item_interacted", item_name, item_description, item_texture)
