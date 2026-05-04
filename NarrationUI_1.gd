extends CanvasLayer

signal narration_finished

@onready var dialogue_text = $Panel/DialogueText
@onready var timer = $Timer
@onready var music := $"../AudioStreamPlayer2D"

var lines = []
var current_index = 0
var is_active = false

func _ready():
	hide()
	timer.wait_time = 3.0
	timer.autostart = false
	timer.one_shot = true
	dialogue_text.bbcode_enabled = false  # ← penting

func start_narration(narration_lines: Array):
	lines = narration_lines
	current_index = 0
	is_active = true
	show()
	_show_next()

func _show_next():
	if current_index >= lines.size():
		is_active = false
		hide()
		emit_signal("narration_finished")
		return

	# Fade out teks lama
	var tween = create_tween()
	tween.tween_property(dialogue_text, "modulate:a", 0.0, 0.4)
	await tween.finished

	dialogue_text.text = lines[current_index]
	current_index += 1

	# Fade in teks baru
	var tween2 = create_tween()
	tween2.tween_property(dialogue_text, "modulate:a", 1.0, 0.4)
	await tween2.finished

	timer.start()
	await timer.timeout
	_show_next()
