extends Node

@export var music_intro_path : NodePath
@export var music_tense_path : NodePath

@onready var music_intro = get_node(music_intro_path)
@onready var music_tense = get_node(music_tense_path)

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var camera = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

enum Phase { INTRO_DIALOGUE, PAN_TO_AN, PLAYER_CONTROL, AN_DIALOGUE, DONE }
var phase = Phase.INTRO_DIALOGUE

# ===============================
# READY
# ===============================
func _ready():
	ampong.can_move = false
	hitam.visible = true
	hitam.modulate.a = 1.0

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in
# ===============================
func start_opening():
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 1.5)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	_start_intro()

# ===============================
# DIALOG INTRO — sampai Amin bilang "Lihat siapa itu"
# ===============================
func _start_intro():
	phase = Phase.INTRO_DIALOGUE
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 1, "text": "Amin, lihat sungainya! Indah banget pagi ini!"},
		{"name": "Amin", "emotion": 1,  "text": "Iya, Kapuas emang selalu tenang..."},
		{"name": "Ampong", "emotion": 1, "text": "Besok mancing yuk! Lagi air pasang, pasti banyak ikan!"},
		{"name": "Amin", "emotion": 0, "text": "Memangnya kamu sudah izin sama ibu kamu?"},
		{"name": "Ampong", "emotion": 0, "text": "Ya… Belum sih… Nanti aku izin deh!"},
		{"name": "Amin", "emotion": 3,   "text": "Lihat, siapa itu? Berdirinya tepi sekali!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH AMIN BILANG "LIHAT SIAPA ITU" — pan ke An
# ===============================
func _on_intro_finished():
	phase = Phase.PAN_TO_AN
	_pan_to_an()
	music_intro.stop()
	music_tense.play()

func _pan_to_an():
	camera.pan_to(an.global_position)
	await _wait_for_camera_hold()
	await get_tree().create_timer(1.0).timeout
	camera.return_to_player()
	await _wait_for_camera_follow()

	# Setelah kamera balik, Ampong baru bilang
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 3, "text": "Ya! Kita harus memberitahunya, Min… HEII!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_ampong_response_finished, CONNECT_ONE_SHOT)

func _on_ampong_response_finished():
	_enable_player()

# ===============================
# PLAYER CONTROL
# ===============================
func _enable_player():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	quest_ui.show_quest("Dekati anak perempuan di ujung jembatan")

# ===============================
# DIPANGGIL DARI An.gd SAAT INTERACT
# ===============================
func on_an_interacted():
	if phase != Phase.PLAYER_CONTROL:
		return
	phase = Phase.AN_DIALOGUE
	ampong.can_move = false
	quest_ui.hide_quest()
	dialogue_ui.start_dialogue([
		{"name": "??", "emotion": 3, "text": "Jangan… Jangan dekat-dekat aku…"},
		{"name": "Ampong", "emotion": 3, "text": "Aku cuma mau temenan!"},
		{"name": "??", "emotion": 3, "text": "Jangan… Nanti kamu juga bakal jauhin aku… Aku ini orang aneh…"},
		{"name": "Ampong", "emotion": 3, "text": "Ga! Ga bakal. Kok kamu nangis? Jangan nangis, ayo main!"},
	])
	dialogue_ui.dialogue_finished.connect(_an_runs, CONNECT_ONE_SHOT)

# ===============================
# AN LARI KE KIRI DAN MENGHILANG DI TEPI LAYAR
# ===============================
func _an_runs():
	phase = Phase.DONE

	# Hitung batas kiri layar dalam world coordinates
	# Zoom 3.0, lebar layar 1152 → world width = 384
	# An harus jalan sampai keluar layar kiri
	var screen_left = camera.global_position.x - (1152.0 / 3.0 / 2.0) - 20

	an.get_node("AnimatedSprite2D").flip_h = true
	an.get_node("AnimatedSprite2D").play("Walk_Right")

	# An jalan ke kiri sampai tepat di tepi layar
	var dist = an.global_position.x - screen_left
	var duration = dist / 80.0  # kecepatan 80px/s

	var tween = create_tween()
	tween.tween_property(an, "global_position:x", screen_left, duration)\
		 .set_trans(Tween.TRANS_LINEAR)
	# Fade out mulai saat An hampir di tepi
	tween.parallel().tween_property(an, "modulate:a", 0.0, duration)\
		 .set_trans(Tween.TRANS_LINEAR)
	await tween.finished
	an.queue_free()
	
	music_tense.stop()
	music_intro.play()

	await get_tree().create_timer(0.5).timeout
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 3, "text": "Yah, dia lari Min…"},
		{"name": "Amin", "emotion": 3, "text": "Kamu juga kenapa teriak sih?"},
		{"name": "Ampong", "emotion": 0, "text": "Mungkin dia pulang, kita lanjut aja yuk."},
	])
	dialogue_ui.dialogue_finished.connect(_go_to_next_scene, CONNECT_ONE_SHOT)

# ===============================
# PINDAH KE SCENE 3
# ===============================
func _go_to_next_scene():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished
	get_tree().change_scene_to_file("res://Scene3.tscn")

# ===============================
# HELPERS
# ===============================
func _wait_for_camera_hold() -> void:
	while camera.state != camera.CamState.CUTSCENE_HOLD:
		await get_tree().process_frame

func _wait_for_camera_follow() -> void:
	while camera.state != camera.CamState.FOLLOW:
		await get_tree().process_frame
