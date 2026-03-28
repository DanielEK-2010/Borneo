extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var narration_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var cam_start : Vector2 = Vector2(-600, -300)
@export var cam_end : Vector2 = Vector2(0, 0)
@export var cam_toko : Vector2 = Vector2(0, 0)

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var narration_ui = get_node(narration_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

enum Phase { NARRATION, DIALOG, PLAYER_CONTROL }
var phase = Phase.NARRATION

# ===============================
# READY
# ===============================
func _ready():
	ampong.can_move = false
	narration_ui.visible = false
	hitam.visible = true
	hitam.modulate.a = 1.0

	# Kamera mulai di atas sungai, zoom in dekat
	cam.global_position = cam_start
	cam.zoom = Vector2(3.0, 3.0)

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in
# ===============================
func start_opening():
	var tween_in = create_tween()
	tween_in.tween_property(hitam, "modulate:a", 0.0, 1.5)
	await tween_in.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout

	# Mulai kamera turun dan narasi BERSAMAAN
	_move_camera_cinematic()
	start_narration()

# ===============================
# KAMERA TURUN PELAN TANPA BERHENTI
# ===============================
func _move_camera_cinematic():
	# Turun sangat pelan dari atas ke posisi Ampong
	# Durasi panjang supaya lambat — sesuaikan dengan panjang narasi
	var tween = create_tween()
	tween.tween_property(cam, "global_position", cam_end, 12.0)\
		 .set_trans(Tween.TRANS_LINEAR)
	# Saat sampai bawah, langsung ikut Ampong
	await tween.finished
	_attach_camera_to_ampong()

# ===============================
# NARASI — jalan bersamaan dengan kamera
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
	# Narasi selesai tapi kamera mungkin masih jalan
	# Tunggu kamera sampai bawah dulu kalau belum
	pass

# ===============================
# KAMERA SAMPAI BAWAH — ikut Ampong
# ===============================
func _attach_camera_to_ampong():
	cam.reparent(ampong)
	cam.position = Vector2.ZERO
	# Zoom gameplay lebih dekat
	cam.zoom = Vector2(3.5, 3.5)

	# Kalau narasi sudah selesai, langsung dialog
	# Kalau belum, tunggu narasi selesai
	if phase == Phase.NARRATION:
		narration_ui.narration_finished.connect(_start_dialog_after_attach, CONNECT_ONE_SHOT)
	else:
		_start_dialog_after_attach()

func _start_dialog_after_attach():
	start_dialog_intro()

# ===============================
# DIALOG
# ===============================
func start_dialog_intro():
	phase = Phase.DIALOG
	dialogue_ui.start_dialogue([
		{"name": "Amin",   "text": "Indah sekali pagi ini ya, Pong."},
		{"name": "Ampong", "text": "Iya, suasananya tenang sekali."},
		{"name": "Amin",   "text": "Eh, ayo ke jembatan Kapuas! Sudah lama kita tidak ke sana."},
		{"name": "Ampong", "text": "Boleh! Ayo!"},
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
