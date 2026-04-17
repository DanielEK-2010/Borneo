extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var ibu_amin_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var illustration_path : NodePath

@export var ampong_start : Vector2 = Vector2(-61, 29)
@export var ampong_start2 : Vector2 = Vector2(-64, 39)
@export var amin_start : Vector2 = Vector2(-43, 43)
@export var amin_start2 : Vector2 = Vector2(-43, 39)
@export var an_start : Vector2 = Vector2(-22, 41)
@export var an_start2 : Vector2 = Vector2(-22, 37)
@export var ibu_amin_start : Vector2 = Vector2(69, -6)
@export var ibu_amin_target : Vector2 = Vector2(-32, 15)
@export var ibu_amin_start2 : Vector2 = Vector2(21, -199)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var ibu_amin = get_node(ibu_amin_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var illustration = get_node(illustration_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = ampong_start
	amin.position = amin_start
	an.position = an_start
	ibu_amin.position = ibu_amin_start

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Right")
	amin.get_node("AnimatedSprite2D").play("Idle_Up")
	an.get_node("AnimatedSprite2D").play("Idle_Up")
	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ibu_amin.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween3 = create_tween()
	tween3.tween_property(ibu_amin, "position", ibu_amin_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween3.finished

	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.3).timeout
	start_dialog_openingg()

# ===============================
# DIALOG OPENINGG
# ===============================
func start_dialog_openingg():
	dialogue_ui.start_dialogue([
		{"name": "Ibu Amin", "text": "Maaf telah menunggu, ini silahkan dimakan"},
		{"name": "Ampong", "emotion": 1, "text": "Wah! Enak banget! Ibunya Amin paling jago masak deh!"},
		{"name": "Ibu Amin", "text": "Aduh... Jangan gitu dong Ampong, Ibu jadi malu nih haha"},
		{"name": "An", "emotion": 1, "text": "Enak sekali... berbeda dengan kemarin... tapi... sama hangatnya..."},
		{"name": "Ibu Amin", "text": "Karena setiap budaya punya cara sendiri untuk menunjukkan cinta, An… "},
		{"name": "Ibu Amin", "text": "Oh iya Amin, selagi kita semua disini, ceritakan lah tentang Robo-Robo"},
		{"name": "Ampong", "emotion": 0, "text": "Robo-robo? Apa itu?"},
		{"name": "Amin", "emotion": 0, "text": "Robo-robo itu adalah doa tolak bala, terus kami makan saprahan",
		"popup": preload("res://Robo robo.jpg")},
		{"name": "An", "emotion": 0, "text": "Saprahan..? Apa itu?"},
		{"name": "Amin", "emotion": 0, "text": "Saprahan itu makan bersama di luar rumah, saling berbicara dengan satu sama lain… mempererat hubungan dengan keluarga deh. Banyak lomba-lomba dan penampilan juga!",
		"popup": preload("res://Saprahan.jpg")},
		{"name": "Ampong", "emotion": 1, "text": "Wih! Mirip Naik Dango dong, haha!"},
		{"name": "Ibu Amin", "text": " Baiklah, ibu masuk dulu ya, kalian disini saja."},
		{"name": "Amin", "emotion": 1, "text": "Baik bu"},
	])
	dialogue_ui.dialogue_finished.connect(_on_openingg_finished, CONNECT_ONE_SHOT)

func _on_openingg_finished():
	await get_tree().create_timer(0.5).timeout
	_transition_beranda()

# ===============================
# TRANSITION BERANDA
# ===============================
func _transition_beranda():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished
	_transition_beranda2()

# ===============================
# TRANSITION BERANDA2
# ===============================
func _transition_beranda2():
	ampong.position = ampong_start2
	amin.position = amin_start2
	an.position = an_start2
	ibu_amin.position = ibu_amin_start2

	ampong.get_node("AnimatedSprite2D").play("Idle_Down")
	amin.get_node("AnimatedSprite2D").play("Idle_Down")
	an.get_node("AnimatedSprite2D").play("Idle_Down")
	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.5).timeout
	start_dialog_wellwellwell()

# ===============================
# DIALOG WELL WELL WELL
# ===============================
func start_dialog_wellwellwell():
	dialogue_ui.start_dialogue([
		{"name": "Amin", "emotion": 3, "text": "An... kamu bahagia?"},
		{"name": "An", "emotion": 0, "text": "..."},
	])
	dialogue_ui.dialogue_finished.connect(_on_wellwellwell_finished, CONNECT_ONE_SHOT)

func _on_wellwellwell_finished():
	await get_tree().create_timer(0.5).timeout
	_bro()

# ===============================
# BRO
# ===============================
func _bro():
	illustration.modulate.a = 0.0
	illustration.visible = true
	var tween = create_tween()
	tween.tween_property(illustration, "modulate:a", 1.0, 1.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	_bro2()

# ===============================
# BRO
# ===============================
func _bro2():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Iya... untuk pertama kalinya... aku merasa... bahagia."},
		{"name": "An", "emotion": 1, "text": "Terima kasih... terima kasih sudah... menerima aku..."},
		{"name": "Ampong", "emotion": 1, "text": "Kamu bagian dari kami sekarang, An!"},
		{"name": "Amin", "emotion": 1, "text": "Selamanya."},
	])
	dialogue_ui.dialogue_finished.connect(_on_bro2_finished, CONNECT_ONE_SHOT)

func _on_bro2_finished():
	await get_tree().create_timer(0.5).timeout
	_transition_closing()

# ===============================
# CLOSING
# ===============================
func _transition_closing():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 3.0)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 12.tscn")
