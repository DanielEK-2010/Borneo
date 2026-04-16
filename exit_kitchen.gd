extends Area2D

@export var cutscene_manager_8a_path : NodePath
@onready var cutscene_manager_8a = get_node(cutscene_manager_8a_path)

var triggered = false  # ← tambah ini

func _on_body_entered(body):
	if body.name == "Ampong" and not triggered:
		triggered = true  # ← langsung kunci
		cutscene_manager_8a.go_to_scene8b()
