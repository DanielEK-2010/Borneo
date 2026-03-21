extends Area2D

@export var cutscene_manager_path : NodePath
@onready var cutscene_manager = get_node(cutscene_manager_path)

var triggered = false

func _on_body_entered(_body):
	if _body.name == "Ampong" and not triggered:
		triggered = true
		cutscene_manager.go_to_scene4()
