extends CanvasLayer

signal dialogue_finished

@onready var dialogue_text = $Panel/DialogueText
@onready var name_label = $Panel/Label
@onready var portrait = $Panel/TextureRect
@onready var timer = $Timer
@onready var audio_player = $Panel/AudioStreamPlayer2D

var lines = []
var current_line = 0
var is_active = false  # ← tambah flag ini

var portrait_db = {
	"Amin":   preload("res://Aminn Picture 2.png"), preload("")
	"Ampong": preload("res://Ampong Picture 2.png"),
	"An":     preload("res://Aminn Picture 2.png"),
	"??":     preload("res://Aminn Picture 2.png")
}

func _ready():
	hide()
	timer.wait_time = 0.05
	timer.autostart = false

func start_dialogue(new_lines):
	lines = new_lines
	current_line = 0
	is_active = true   # ← aktifkan
	show()
	show_line()

func show_line():
	if current_line >= lines.size():
		is_active = false  # ← matikan sebelum hide
		hide()
		audio_player.stop()
		timer.stop()
		emit_signal("dialogue_finished")
		return
	var line_data = lines[current_line]
	name_label.text = line_data["name"]
	dialogue_text.text = line_data["text"]
	dialogue_text.visible_characters = 0
	portrait.texture = portrait_db.get(name_label.text, null)
	audio_player.stop()
	timer.start()

func _on_timer_timeout():
	var total = dialogue_text.text.length()
	if dialogue_text.visible_characters < total:
		dialogue_text.visible_characters += 1
		audio_player.stop()
		audio_player.play()
	else:
		timer.stop()
		audio_player.stop()

func _input(event):
	if not is_active:   # ← guard utama, bukan cuma visible
		return
	if not visible:
		return
	if event.is_action_pressed("ui_accept"):
		var total = dialogue_text.text.length()
		if dialogue_text.visible_characters < total:
			dialogue_text.visible_characters = total
			timer.stop()
			audio_player.stop()
		else:
			current_line += 1
			show_line()
