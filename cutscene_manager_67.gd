extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var enter_rumah_panjang_path : NodePath

@export var ampong_spawn : Vector2 = Vector2(22, 190)
@export var ampong_target : Vector2 = Vector2(21, 134)
@export var amin_spawn : Vector2 = Vector2(81, 185)
@export var amin_target : Vector2 = Vector2(103, 110)
@export var an_spawn : Vector2 = Vector2(81, 185)
@export var an_target : Vector2 = Vector2(41, 17)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var enter_rumah_panjang = get_node(enter_rumah_panjang_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn

	cam.position = Vector2.ZERO


	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Up")
	amin.get_node("AnimatedSprite2D").play("Idle_Up")
	an.get_node("AnimatedSprite2D").play("Idle_Up")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ampong.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ampong.get_node("AnimatedSprite2D").play("Idle_Up")

	amin.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween2 = create_tween()
	tween2.tween_property(amin, "position", amin_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	amin.get_node("AnimatedSprite2D").play("Idle_Up")

	an.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween3 = create_tween()
	tween3.tween_property(an, "position", an_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween3.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")

	await get_tree().create_timer(0.3).timeout
	start_dialog_openingg()

# ===============================
# DIALOG OPENINGG
# ===============================
func start_dialog_openingg():
	dialogue_ui.start_dialogue([
		{"name": "Ampong",   "text": "An! Ini dia rumah panjang! Keren kan?!"},
		{"name": "An", "text": "Besar... sekali..."},
		{"name": "Amin",   "text": "An... kamu kenapa?"},
		{"name": "An",     "text": "Aku... aku takut... Bagaimana kalau... orang-orang di dalam... tidak suka aku ada di sini? Bagaimana kalau... mereka marah karena aku... datang..."},
		{"name": "Ampong", "text": "Tidak mungkin! Di rumah panjang, semua orang adalah keluarga. Kamu... juga keluarga kami sekarang."},
		{"name": "Amin",   "text": "Rumah panjang itu simbol kebersamaan, An. Tidak ada yang akan menolakmu. Kami berjanji."},
		{"name": "An", "text": "Tapi... bagaimana kalau..."},
		{"name": "Ampong",   "text": "Aku di sini. Amin juga. Kamu tidak sendirian, ingat?"},
		{"name": "Ampong",     "text": "Ayo kita masuk!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_openingg_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_openingg_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Masuk ke dalam Rumah Radank")
	enter_rumah_panjang.get_node("CollisionShape2D").disabled = false

# ===============================
# TRIGGER - dipanggil dari ExitKitchen.gd
# ===============================
func go_to_scene7():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 7.tscn")
