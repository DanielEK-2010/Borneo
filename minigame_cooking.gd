extends Node2D

func _ready():
	var overlay = get_node("SceneTransition/ColorRect")
	overlay.color = Color(0, 0, 0, 1)
	var tween = create_tween()
	tween.tween_property(overlay, "color", Color(0, 0, 0, 0), 0.5)
