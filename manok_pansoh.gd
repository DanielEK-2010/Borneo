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

var is_open: bool = false
signal item_closed

func _unhandled_input(event):
	if event.is_action_pressed("Interact"):
		if is_open:
			emit_signal("item_closed")
			is_open = false
		elif player_nearby:
			emit_signal("item_interacted", item_name, item_description, item_texture)
			is_open = true
