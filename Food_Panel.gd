extends CanvasLayer

signal panel_closed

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

func _unhandled_input(event):
	if visible and event.is_action_pressed("Interact"):
		visible = false
		emit_signal("panel_closed")
		get_viewport().set_input_as_handled()
