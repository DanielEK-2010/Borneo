extends CanvasLayer

@onready var label = $Panel/Label

func show_quest(text):
	print("label: ", label)
	print("text: ", text)
	label.text = "Quest Baru: " + text
	visible = true

func hide_quest():
	visible = false
	
