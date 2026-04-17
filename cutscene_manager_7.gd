extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var nenek_ampong_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var king_bibinge2_path : NodePath
@export var king_bibinge3_path : NodePath
@export var npc_kingbibinge2_path : NodePath
@export var king_bibinge4_path : NodePath
@export var king_baba2_path : NodePath
@export var king_baba3_path : NodePath
@export var king_baba4_path : NodePath
@export var npc_kingbaba2_path : NodePath

@export var ampong_spawn : Vector2 = Vector2(0, 140)
@export var ampong_target : Vector2 = Vector2(0, 23)
@export var ampong_target2 : Vector2 = Vector2(132, 23)
@export var amin_spawn : Vector2 = Vector2(0, 120)
@export var amin_target : Vector2 = Vector2(-15, 44)
@export var amin_target2 : Vector2 = Vector2(95, 23)
@export var an_spawn : Vector2 = Vector2(0, 120)
@export var an_target : Vector2 = Vector2(15, 44)
@export var an_target2 : Vector2 = Vector2(117, 23)
@export var nenek_ampong_start : Vector2 = Vector2(0, -26)
@export var nenek_ampong_target : Vector2 = Vector2(17, 6)
@export var nenek_ampong_target2 : Vector2 = Vector2(159, 23)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var nenek_ampong = get_node(nenek_ampong_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var king_bibinge2 = get_node(king_bibinge2_path)
@onready var king_bibinge3 = get_node(king_bibinge3_path)
@onready var npc_kingbibinge2 = get_node(npc_kingbibinge2_path)
@onready var king_bibinge4 = get_node(king_bibinge4_path)
@onready var king_baba2 = get_node(king_baba2_path)
@onready var king_baba3 = get_node(king_baba3_path)
@onready var king_baba4 = get_node(king_baba4_path)
@onready var npc_kingbaba2 = get_node(npc_kingbaba2_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn
	nenek_ampong.position = nenek_ampong_start

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	nenek_ampong.get_node("AnimatedSprite2D").play("Idle_Down")
	npc_kingbaba2.get_node("AnimatedSprite2D").play("default")
	npc_kingbibinge2.get_node("AnimatedSprite2D").play("Idle_Down")

	king_bibinge2.get_node("AnimatedSprite2D").flip_h = true
	king_bibinge2.get_node("AnimatedSprite2D").play("Idle_Right")

	king_bibinge3.get_node("AnimatedSprite2D").play("Idle_Right")
	king_bibinge4.get_node("AnimatedSprite2D").play("Idle_Right")

	king_baba2.get_node("AnimatedSprite2D").flip_h = true
	king_baba2.get_node("AnimatedSprite2D").play("Idle_Right")

	king_baba3.get_node("AnimatedSprite2D").play("Idle_Right")

	king_baba4.get_node("AnimatedSprite2D").flip_h = true
	king_baba4.get_node("AnimatedSprite2D").play("Idle_Right")
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ampong.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ampong.get_node("AnimatedSprite2D").play("Idle_Up")

	amin.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween2 = create_tween()
	tween2.tween_property(amin, "position", amin_target, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	amin.get_node("AnimatedSprite2D").play("Idle_Up")

	an.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween3 = create_tween()
	tween3.tween_property(an, "position", an_target, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween3.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")

	await get_tree().create_timer(0.3).timeout
	start_dialog_rumah_panjang1()

# ===============================
# DIALOG RUMAH PANJANG
# ===============================
func start_dialog_rumah_panjang1():
	dialogue_ui.start_dialogue([
		{"name": "Nenek Ampong", "text": "Ampong, cucuku! Siapa teman manismu ini?"},
		{"name": "Ampong", "emotion": 1, "text": "Nenek! Ini teman baru kami! Namanya An"},
	])
	dialogue_ui.dialogue_finished.connect(_on_rumah_panjang1_finished, CONNECT_ONE_SHOT)

func _on_rumah_panjang1_finished():
	await get_tree().create_timer(0.5).timeout
	_nenek_ampong_datang()

# ===============================
# NENEK AMPONG BERJALAN MENDEKATI AN
# ===============================
func _nenek_ampong_datang():
	nenek_ampong.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(nenek_ampong, "position", nenek_ampong_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	nenek_ampong.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.5).timeout
	start_dialog_rumah_panjang2()

# ===============================
# DIALOG RUMAH PANJANG 2
# ===============================
func start_dialog_rumah_panjang2():
	dialogue_ui.start_dialogue([
		{"name": "Nenek Ampong", "text": "An... nama yang indah untuk anak yang cantik"},
		{"name": "Nenek Ampong", "text": "Jangan takut, cucuku. Mata Nenek sudah tua, tapi Nenek masih bisa melihat... kamu punya hati yang baik"},
		{"name": "Nenek Ampong", "text": "Selamat datang pulang, cucuku. Rumah ini... juga rumahmu"},
		{"name": "An", "emotion": 1, "text": "Te... terima kasih... Nenek..."},
		{"name": "An", "emotion": 0, "text": "Ramai... sekali..."},
		{"name": "Ampong", "emotion": 1, "text": "Iya! Enak kan? Nggak pernah sepi! Selalu ada yang bisa diajak main!"},
		{"name": "An", "emotion": 0, "text": "Di rumahku... selalu... sunyi..."},
		{"name": "Amin", "emotion": 1, "text": "Sekarang kamu punya tempat yang ramai, An. Kapan pun kamu merasa kesepian... datang ke sini."},
		{"name": "Ampong", "emotion": 1, "text": "Ayo ikut nenek! Nenek akan menunjukkan budaya kami"}
	])
	dialogue_ui.dialogue_finished.connect(_on_rumah_panjang2_finished, CONNECT_ONE_SHOT)

func _on_rumah_panjang2_finished():
	await get_tree().create_timer(0.5).timeout
	_jalan_jalan()

# ===============================
# JALAN JALAN
# ===============================
func _jalan_jalan():
	nenek_ampong.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween = create_tween()
	tween.tween_property(nenek_ampong, "position", nenek_ampong_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	nenek_ampong.get_node("AnimatedSprite2D").play("Idle_Down")

	ampong.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ampong.get_node("AnimatedSprite2D").play("Idle_Down")

	an.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween3 = create_tween()
	tween3.tween_property(an, "position", an_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween3.finished

	an.get_node("AnimatedSprite2D").play("Idle_Down")

	amin.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween2 = create_tween()
	tween2.tween_property(amin, "position", amin_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	amin.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.5).timeout
	start_dialog_makanan()

# ===============================
# MAKANAN
# ===============================
func start_dialog_makanan():
	dialogue_ui.start_dialogue([
		{"name": "Nenek Ampong", "text": "Ini makanan khas kami. Hari ini Nenek masak Manok Pansoh dan Tumpi"},
		{"name": "Amin", "emotion": 0, "text": "Manok Pansoh itu apa nek?"},
		{"name": "Nenek Ampong", "text": "Manok pansoh itu Ayam yang dimasukkan kedalam bambu, kemudian dibakar… Sangat enak loh…",
			"popup": preload("res://Manok Pansoh.jpg")},
		{"name": "An", "emotion": 1, "text": "Enak... hangat... rasanya... seperti... pelukan..."},
		{"name": "Nenek Ampong", "text": "Karena dibuat dengan cinta, cucu"},
		{"name": "Ampong", "emotion": 0, "text": "Nek! Tumpinya sepertinya kurang, sudah habis!"},
		{"name": "Nenek Ampong", "text": "Kamu yang makan ya Ampong?"},
		{"name": "Ampong", "emotion": 1, "text": "Kami bantu buat boleh nggak nek?"},
		{"name": "Nenek Ampong", "text": "Boleh… Bahan-bahannya harusnya masih ada di dapur… Yakin bisa buat sendiri?"},
		{"name": "Ampong", "emotion": 1, "text": "Bisa dong nek! Ampong udah besar"},
		{"name": "Nenek Ampong", "text": "Amin… Perhatikan Ampong ya…"},
		{"name": "Amin", "emotion": 0, "text": "Iya Nek, ayo An, kita pergi bersama"}
	])
	dialogue_ui.dialogue_finished.connect(_on_makanan_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_makanan_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Pergi ke dapur di sebelah kanan")

# ===============================
# TRIGGER - dipanggil dari ExitToKitchen.gd
# ===============================
func go_to_scene8():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 8.tscn")
