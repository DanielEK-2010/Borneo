extends Node2D

signal dress_up_finished(chosen_outfit: int)

# ===== DATA BAJU =====
var outfits = [
	{
		"name": "Baju Bali",
		"texture": preload("res://addons/BORNEO PNG/AN DRESS UP!  BALI fit.png"),  # ganti path sesuai asset
		"comments": [
			"Wah, baju ini cantik sekali!",
			"Warnanya indah, cocok untukmu!",
			"Ibu Amin pasti suka ini!"
		]
	},
	{
		"name": "Baju Jawa",
		"texture": preload("res://addons/BORNEO PNG/AN DRESS UP! JAWA fit.png"),  # ganti path sesuai asset
		"comments": [
			"Hmm, warna biru yang elegan...",
			"Seperti langit sore hari!",
			"Cocok juga nih!"
		]
	},
	{
		"name": "Baju Melayu",
		"texture": preload("res://addons/BORNEO PNG/AN DRESS UP! melayu fit.png"),  # ganti path sesuai asset
		"comments": [
			"Wah, segar sekali warnanya!",
			"Seperti daun yang baru tumbuh!",
			"Cantik banget!"
		]
	},
]

var current_index = 0

@onready var an_clothes = $An_Clothes
@onready var right_btn = $UI/Right
@onready var left_btn = $UI/Left
@onready var finish_btn = $UI/FinishButton
@onready var name_label = $UI/DialogueLabel
@onready var dialogue_ui = $DialogueUI

func _ready():
	right_btn.pressed.connect(_on_right)
	left_btn.pressed.connect(_on_left)
	finish_btn.pressed.connect(_on_finish)
	_update_display()

func _on_right():
	current_index = (current_index + 1) % outfits.size()
	_update_display()
	_show_comment()

func _on_left():
	current_index = (current_index - 1 + outfits.size()) % outfits.size()
	_update_display()
	_show_comment()

func _update_display():
	an_clothes.texture = outfits[current_index]["texture"]
	name_label.text = outfits[current_index]["name"]

func _show_comment():
	var comments = outfits[current_index]["comments"]
	var random_comment = comments[randi() % comments.size()]
	dialogue_ui.start_dialogue([
		{"name": "An", "text": random_comment}
	])

func _on_finish():
	emit_signal("dress_up_finished", current_index)
	queue_free()
