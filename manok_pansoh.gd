extends Area2D

@export var item_name: String = "Manok Pansoh"
@export var item_description: String = "Ayam yang dimasak dalam bambu"
@export var item_texture: Texture2D
@export var food_panel_ui_path: NodePath
@onready var food_panel_ui = get_node(food_panel_ui_path)

signal item_interacted(item_name, description, texture)

var player_nearby: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false

func _unhandled_input(event):
	if player_nearby and event.is_action_pressed("Interact"):
		if food_panel_ui and food_panel_ui.visible:
			return  # panel is open, don't re-trigger
		print("emitting!")
		emit_signal("item_interacted", item_name, item_description, item_texture)
