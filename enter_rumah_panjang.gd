extends Area2D

@export var cutscene_manager_67_path : NodePath
@onready var cutscene_manager_67 = get_node(cutscene_manager_67_path)

var triggered = false  # ← tambah ini

func _on_body_entered(body):
	if body.name == "Ampong" and not triggered:
		triggered = true  # ← langsung kunci
		cutscene_manager_67.go_to_scene_7()
