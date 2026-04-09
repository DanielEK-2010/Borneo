extends Area2D

@export var cutscene_manager_12_path : NodePath
@onready var cutscene_manager_12 = get_node(cutscene_manager_12_path)

var triggered = false  # ← tambah ini

func _on_body_entered(body):
	if body.name == "Ampong" and not triggered:
		triggered = true  # ← langsung kunci
		cutscene_manager_12.go_to_scene13()
