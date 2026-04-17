extends CanvasLayer

signal panel_closed

var can_close: bool = false

@onready var texture_rect = $Panel/HBoxContainer/TextureRect
@onready var name_label = $Panel/HBoxContainer/VBoxContainer/Label
@onready var desc_label = $Panel/HBoxContainer/VBoxContainer/RichTextLabel

func _ready():
	visible = false

func show_item(item_name: String, desc: String, tex: Texture2D):
	name_label.text = item_name
	desc_label.text = desc
	texture_rect.texture = tex
	visible = true
	can_close = false
	await get_tree().create_timer(0.3).timeout
	can_close = true

func _unhandled_input(event):
	if visible and event.is_action_pressed("Interact"):
		get_viewport().set_input_as_handled()  # block ALL other handlers
		if can_close:
			visible = false
			emit_signal("panel_closed")
