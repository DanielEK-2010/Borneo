extends CanvasLayer
signal dialogue_finished

@onready var dialogue_text = $Panel/DialogueText
@onready var name_label = $Panel/Label
@onready var portrait = $Panel/TextureRect
@onready var timer = $Timer
@onready var audio_player = $Panel/AudioStreamPlayer2D
@onready var popup_image = $Panel/Popup_Image  # your TextureRect for food pics

var lines = []
var current_line = 0
var is_active = false

var portrait_db = {
	"Amin":   [preload("res://Amin Normal.png"), preload("res://Amin Happy.png"), preload("res://Amin Whaaat.png"), preload("res://Amin Sad.png")],
	"Ampong": [preload("res://Ampong Normal.png"), preload("res://Ampong Happy.png"), preload("res://Ampong Whaaat.png"), preload("res://Ampong Sad.png")],
	"An":     [preload("res://An Normal.png"), preload("res://An Happy.png"), preload("res://An Whaaat.png"), preload("res://An Sad.png")],
	"??":     [preload("res://An Normal.png"), preload("res://An Happy.png"), preload("res://An Whaaat.png"), preload("res://An Sad.png")]
}

func _ready():
	hide()
	timer.wait_time = 0.05
	timer.autostart = false
	popup_image.visible = false  # hidden by default

func start_dialogue(new_lines):
	lines = new_lines
	current_line = 0
	is_active = true
	show()
	show_line()

func show_line():
	if current_line >= lines.size():
		is_active = false
		hide()
		audio_player.stop()
		timer.stop()
		_hide_popup()  # make sure popup is gone when dialogue ends
		emit_signal("dialogue_finished")
		return

	var line_data = lines[current_line]
	name_label.text = line_data["name"]
	dialogue_text.text = line_data["text"]
	dialogue_text.visible_characters = 0

	var char_name = line_data["name"]
	var emotion = line_data.get("emotion", 0)
	portrait.texture = portrait_db[char_name][emotion] if portrait_db.has(char_name) else null

	# Check if this line has a popup image
	if line_data.has("popup"):
		_show_popup(line_data["popup"])
	else:
		_hide_popup()

	audio_player.stop()
	timer.start()

func _show_popup(texture):
	popup_image.texture = texture
	popup_image.visible = true
	popup_image.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(popup_image, "modulate:a", 1.0, 0.3)\
		.set_trans(Tween.TRANS_SINE)

func _hide_popup():
	if not popup_image.visible:
		return
	var tween = create_tween()
	tween.tween_property(popup_image, "modulate:a", 0.0, 0.3)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	popup_image.visible = false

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
	if not is_active:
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
