extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ampong":
		body.in_fishing_zone = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Ampong":
		body.in_fishing_zone = false
