extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var illustration_path : NodePath

@export var ampong_start : Vector2 = Vector2(-20, 30)
@export var amin_start : Vector2 = Vector2(20, 25)
@export var an_spawn : Vector2 = Vector2(80, 400)
@export var an_target : Vector2 = Vector2(80, 60)

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var illustration = get_node(illustration_path)

# ===============================
# READY
# ===============================
func _ready():
	if Global.from_minigame:
		Global.from_minigame = false
		hitam.visible = false
		ampong.position = ampong_start
		amin.position = amin_start
		an.position = an_target
		an.visible = true
		an.get_node("AnimatedSprite2D").play("Idle_Up")
		ampong.get_node("AnimatedSprite2D").play("Idle_Down")
		amin.get_node("AnimatedSprite2D").play("Idle_Down")
		await get_tree().process_frame
		cam.position = Vector2.ZERO
		await get_tree().create_timer(0.3).timeout
		start_dialog_mancing()
		return

	# Normal flow dari awal
	hitam.visible = true
	hitam.modulate.a = 1.0
	MusicManager.stop_music()
	MusicManager.play_song(preload("res://Friendship Backroads.mp3"))
	ampong.position = ampong_start
	amin.position = amin_start
	an.position = an_spawn
	an.visible = false
	ampong.get_node("AnimatedSprite2D").play("Idle_Down")
	amin.get_node("AnimatedSprite2D").play("Idle_Down")
	cam.position = Vector2.ZERO
	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in
# ===============================
func start_opening():
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false
	await get_tree().create_timer(0.3).timeout
	start_dialog_nunggu()

# ===============================
# DIALOG AMPONG & AMIN NUNGGU
# ===============================
func start_dialog_nunggu():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Amin, kamu rasa dia bakal datang ngak?"},
		{"name": "Amin",   "text": "Entahlah, kita tunggu saja dulu."},
		{"name": "Ampong", "text": "Semoga dia datang deh!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_nunggu_finished, CONNECT_ONE_SHOT)

func _on_nunggu_finished():
	await get_tree().create_timer(0.5).timeout
	_an_datang()

# ===============================
# AN DATANG DARI BAWAH
# ===============================
func _an_datang():
	an.visible = true
	an.get_node("AnimatedSprite2D").flip_h = false
	an.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween = create_tween()
	tween.tween_property(an, "position", an_target, 3.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")
	await get_tree().create_timer(0.5).timeout
	start_dialog_perkenalan()

# ===============================
# DIALOG PERKENALAN
# ===============================
func start_dialog_perkenalan():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Nah kan dia mau main!"},
		{"name": "Amin",   "text": "Kamu… Tidak apa-apa? Namamu siapa?"},
		{"name": "An",     "text": "… Namaku An"},
		{"name": "Amin",   "text": "Namaku Amin. Ini Ampong. Kamu yang kemarin di jembatan ya?"},
		{"name": "Ampong", "text": "Kok nangis sih? Kan kita di sini mau main dan bersenang-senang!"},
		{"name": "Amin",   "text": "Gimana sih Ampong…"},
		{"name": "Ampong", "text": "Ada bawa alat pancing ga Amin?"},
		{"name": "Amin",   "text": "Ada dong, kan kemarin udah janjian."},
		{"name": "Ampong", "text": "Nanti An juga ikut mancing ya, kebetulan aku bawa 2!"},
		{"name": "Amin",   "text": "Tidak apa-apa ya An?"},
		{"name": "An",     "text": "Iya tidak apa-apa."},
		{"name": "Ampong", "text": "Ayo! Aku tahu tempat yang bagus!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_perkenalan_finished, CONNECT_ONE_SHOT)

func _on_perkenalan_finished():
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://Minigame_Mancing_1.tscn")  # sesuaikan path

# ===============================
# DIALOG MANCING — dipanggil setelah balik dari minigame
# ===============================
func start_dialog_mancing():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Tangkapan besar nih! Jarang banget dapat yang besar!"},
		{"name": "Amin",   "text": "Iya, baguslah dapat yang besar."},
		{"name": "Ampong", "text": "Seru banget hari ini, walau Amin nggak dapat apa-apa sih."},
		{"name": "Amin",   "text": "Iya deh, lain kali ajarin ya."},
		{"name": "Ampong", "text": "An nggak dapat apa-apa juga ya? Gimana, tadi seru ga?"},
		{"name": "An",     "text": "Iya… Seru."},
	])
	dialogue_ui.dialogue_finished.connect(_on_mancing_finished, CONNECT_ONE_SHOT)

func _on_mancing_finished():
	await get_tree().create_timer(0.5).timeout
	_mancing_illustration()
# ===============================
# DIALOG MANCING ILLUSTRATION — dipanggil setelah balik dari minigame
# ===============================
func _mancing_illustration():
	illustration.modulate.a = 0.0
	illustration.visible = true
	var tween = create_tween()
	tween.tween_property(illustration, "modulate:a", 1.0, 1.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	_mancing_illustration2()
# ===============================
# DIALOG MANCING ILLUSTRATION — dipanggil setelah balik dari minigame
# ===============================
func _mancing_illustration2():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Karena kamu ikut hari ini, ikan ini untuk kamu aja!"},
		{"name": "An",     "text": "Serius? Nggak perlu… Aku juga hanya melihat kalian, tidak membantu…"},
		{"name": "Ampong", "text": "Tidak apa-apa, ini hadiah kamu ikut main sama kami!"},
		{"name": "An",     "text": "… Makasih ya…"},
		{"name": "Amin",   "text": "Udah sore nih, orang tua kamu pasti mencari kamu An, pulang saja."},
		{"name": "Ampong", "text": "Besok main lagi ya! Ketemuan di sini lagi!"},
		{"name": "An",     "text": "… Baiklah… Terima kasih."},
	])
	dialogue_ui.dialogue_finished.connect(_on_mancing_illustration2_finished, CONNECT_ONE_SHOT)

func _on_mancing_illustration2_finished():
	await get_tree().create_timer(0.5).timeout
	_mancing_illustration3()

# ===============================
# DIALOG MANCING ILLUSTRATION — dipanggil setelah balik dari minigame
# ===============================
func _mancing_illustration3():
	var tween = create_tween()
	tween.tween_property(illustration, "modulate:a", 0.0, 1.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	illustration.visible = false
	_an_pulang()

# ===============================
# AN PULANG
# ===============================
func _an_pulang():
	an.get_node("AnimatedSprite2D").play("Walk_Down")
	var tween = create_tween()
	tween.tween_property(an, "position", an_spawn, 3.0)\
		 .set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(an, "modulate:a", 0.0, 2.5)
	await tween.finished
	an.queue_free()
	await get_tree().create_timer(0.5).timeout
	_fade_to_next()

# ===============================
# FADE OUT KE SCENE 6
# ===============================
func _fade_to_next():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	get_tree().change_scene_to_file("res://Scene 6 Part 1.tscn")
