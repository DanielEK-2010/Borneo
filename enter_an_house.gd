extends Area2D

@export var cutscene_manager_13_path : NodePath
@onready var cutscene_manager_13 = get_node(cutscene_manager_13_path)

var triggered = false  # ← tambah ini

func _on_body_entered(body):
	if body.name == "Ampong" and not triggered:
		triggered = true  # ← langsung kunci
		cutscene_manager_13.go_to_scene14()
