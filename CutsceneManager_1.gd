extends Node

@export var music_camera_path : NodePath
@export var music_character_path : NodePath

@onready var music_camera = get_node(music_camera_path)
@onready var music_character = get_node(music_character_path)

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var narration_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var cam_start : Vector2 = Vector2(-152, -248)
@export var cam_end : Vector2 = Vector2(-140, 20)
@export var ampong_pos : Vector2 = Vector2(-59, 60)

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var narration_ui = get_node(narration_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

enum Phase { NARRATION, CAMERA_DONE, DIALOG, PLAYER_CONTROL }
var phase = Phase.NARRATION
var narration_done = false
var camera_done = false

# ===============================
# READY
# ===============================
func _ready():
	ampong.can_move = false
	narration_ui.visible = false
	hitam.visible = true
	hitam.modulate.a = 1.0

	cam.global_position = cam_start
	cam.zoom = Vector2(8.0, 8.0)

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Up")
	amin.get_node("AnimatedSprite2D").play("Idle_Up")

	var tween_in = create_tween()
	tween_in.tween_property(hitam, "modulate:a", 0.0, 1.5)
	await tween_in.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	_move_camera_cinematic()
	start_narration()

# ===============================
# KAMERA TURUN PELAN KE JEMBATAN
# ===============================
func _move_camera_cinematic():
	music_camera.play() # 🔥 mulai lagu cinematic

	var tween = create_tween()
	tween.tween_property(cam, "global_position", cam_end, 11.0)\
		 .set_trans(Tween.TRANS_LINEAR)

	await tween.finished
	camera_done = true
	_try_transition()

# ===============================
# NARASI
# ===============================
func start_narration():
	phase = Phase.NARRATION
	narration_ui.start_narration([
		"Pagi yang tenang menyelimuti Sungai Kapuas.",
		"Air mengalir pelan memantulkan cahaya keemasan.",
		"Kabut tipis menciptakan suasana magis dan damai."
	])
	narration_ui.narration_finished.connect(_on_narration_finished, CONNECT_ONE_SHOT)

func _on_narration_finished():
	narration_done = true
	_try_transition()

# ===============================
# CEK KEDUANYA SELESAI
# ===============================
func _try_transition():
	if not narration_done or not camera_done:
		return
	_smooth_to_ampong()

# ===============================
# SMOOTH KE AMPONG
# ===============================
func _smooth_to_ampong():
	var tween = create_tween()
	tween.tween_property(cam, "global_position", ampong_pos, 2.0)\
		 .set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.parallel().tween_property(cam, "zoom", Vector2(3.5, 3.5), 2.0)
	await tween.finished

	# 🔁 TRANSISI LAGU (fade biar halus)
	var fade = create_tween()
	fade.tween_property(music_camera, "volume_db", -40, 1.5)
	await fade.finished
	music_camera.stop()

	music_character.volume_db = -40
	music_character.play()

	var fade_in = create_tween()
	fade_in.tween_property(music_character, "volume_db", 0, 1.5)

	# lanjut camera
	var gpos = cam.global_position
	cam.reparent(ampong)
	cam.global_position = gpos

	await get_tree().process_frame
	var tween2 = create_tween()
	tween2.tween_property(cam, "position", Vector2.ZERO, 3.0)\
		  .set_trans(Tween.TRANS_SINE)
	await tween2.finished

	start_dialog_intro()

# ===============================
# DIALOG
# ===============================
func start_dialog_intro():
	phase = Phase.DIALOG
	dialogue_ui.start_dialogue([
		{"name": "Amin",   "emotion": 1, "text": "Indah sekali pagi ini ya, Pong."},
		{"name": "Ampong", "emotion": 1, "text": "Iya, suasananya tenang sekali."},
		{"name": "Amin", "emotion": 1,   "text": "Eh, ayo ke jembatan Kapuas! Sudah lama kita tidak ke sana."},
		{"name": "Ampong", "emotion": 1, "text": "Boleh! Ayo!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_dialogue_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_dialogue_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	quest_ui.show_quest("Pergi menuju Jembatan Kapuas")

# ===============================
# TRIGGER — dipanggil dari ExitToKapuas.gd
# ===============================
func go_to_scene2():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene2.tscn")
