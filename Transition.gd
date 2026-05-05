extends CanvasLayer

@onready var overlay: ColorRect = $ColorRect

func _ready():
	add_to_group("transition")
	overlay.color = Color(0, 0, 0, 1)
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE

func slide_to_scene(_path: String):
	var tween = create_tween()
	tween.tween_property(overlay, "color", Color(0, 0, 0, 1), 0.4)
	tween.tween_callback(func(): get_tree().change_scene_to_file("res://MixingScene.tscn"))
	
