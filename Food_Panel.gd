extends CanvasLayer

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
