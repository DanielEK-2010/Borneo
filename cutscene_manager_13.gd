extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var ayah_an_path : NodePath
@export var ibu_an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var npc1_path : NodePath
@export var npc2_path : NodePath
@export var npc3_path : NodePath
@export var npc4_path : NodePath
@export var npc5_path : NodePath
@export var npc1a_path : NodePath
@export var npc1a2_path : NodePath
@export var npc1a3_path : NodePath
@export var npc1a4_path : NodePath

@export var cam_target : Vector2 = Vector2(87, -85)
@export var ampong_spawn : Vector2 = Vector2(0, 160)
@export var ampong_target : Vector2 = Vector2(0, -7)
@export var amin_spawn : Vector2 = Vector2(0, 160)
@export var amin_target : Vector2 = Vector2(17, -1)
@export var an_spawn : Vector2 = Vector2(0, 160)
@export var an_target : Vector2 = Vector2(-17, -2)
@export var ayah_an_start : Vector2 = Vector2(29, -109)
@export var ayah_an_target : Vector2 = Vector2(-10, -28)
@export var ibu_an_start : Vector2 = Vector2(36, -85)
@export var ibu_an_target : Vector2 = Vector2(11, -29)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var ayah_an = get_node(ayah_an_path)
@onready var ibu_an = get_node(ibu_an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var npc1 = get_node(npc1_path)
@onready var npc2 = get_node(npc2_path)
@onready var npc3 = get_node(npc3_path)
@onready var npc4 = get_node(npc4_path)
@onready var npc5 = get_node(npc5_path)
@onready var npc1a = get_node(npc1a_path)
@onready var npc1a2 = get_node(npc1a2_path)
@onready var npc1a3 = get_node(npc1a3_path)
@onready var npc1a4 = get_node(npc1a4_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn
	ayah_an.position = ayah_an_start
	ibu_an.position = ibu_an_start

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	npc1.get_node("AnimatedSprite2D").play("Idle_Right")
	npc2.get_node("AnimatedSprite2D").play("Idle_Right")
	npc3.get_node("AnimatedSprite2D").play("Idle_Right")
	npc4.get_node("AnimatedSprite2D").play("Idle_Up")
	npc5.get_node("AnimatedSprite2D").play("Idle_Down")
	npc1a.get_node("AnimatedSprite2D").play("Idle_Right")
	npc1a2.get_node("AnimatedSprite2D").play("Idle_Right")
	npc1a3.get_node("AnimatedSprite2D").play("Idle_Down")
	npc1a4.get_node("AnimatedSprite2D").play("Idle_Up")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ampong.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target, 4.0)\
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
	
	ayah_an.get_node("AnimatedSprite2D").play("Idle_Right")
	ibu_an.get_node("AnimatedSprite2D").play("Idle_Right")

	await get_tree().create_timer(0.3).timeout
	start_dialog_openingg()

# ===============================
# DIALOG OPENINGG
# ===============================
func start_dialog_openingg():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 2, "text": "Wah... ramai sekali! Meriah!"},
		{"name": "An", "emotion": 1, "text": "Imlek adalah hari dimana keluarga berkumpul. Kami merayakan tahun baru, berharap keberuntungan, dan bersyukur."},
		{"name": "Ibu An", "text": "An, kamu sudah tiba."},
	])
	dialogue_ui.dialogue_finished.connect(_on_openingg_finished, CONNECT_ONE_SHOT)

func _on_openingg_finished():
	await get_tree().create_timer(0.5).timeout
	_ortu_an_datang()

# ===============================
# ORTU AN DATANG
# ===============================
func _ortu_an_datang():
	ibu_an.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(ibu_an, "position", ibu_an_target, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	ibu_an.get_node("AnimatedSprite2D").play("Idle_Down")

	ayah_an.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween1 = create_tween()
	tween1.tween_property(ayah_an, "position", ayah_an_target, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ayah_an.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.5).timeout
	start_dialog_startup()

# ===============================
# DIALOG RUMAH PANJANG 2
# ===============================
func start_dialog_startup():
	dialogue_ui.start_dialogue([
		{"name": "Ayah An", "text": "Jadi ini Ampong dan Amin yang An ceritakan..."},
		{"name": "Ibu An", "text": "Terima kasih... Terima kasih sudah... membuat An tersenyum lagi..."},
		{"name": "Ibu An", "text": "Kalian tidak tahu... betapa sakitnya... melihat An menangis setiap kami pindah..."},
		{"name": "Ibu An", "text": "Dia selalu... sendirian..."},
		{"name": "Ibu An", "text": "Tapi sekarang... dia punya kalian..."},
		{"name": "An", "emotion": 1, "text": "Ibu... aku bahagia... akhirnya..."},
	])
	dialogue_ui.dialogue_finished.connect(_on_startup_finished, CONNECT_ONE_SHOT)

func _on_startup_finished():
	await get_tree().create_timer(0.5).timeout
	_barongsai()

# ===============================
# BARONGSAI
# ===============================
func _barongsai():
	ibu_an.get_node("AnimatedSprite2D").play("Idle_Right")
	ayah_an.get_node("AnimatedSprite2D").play("Idle_Right")
	ampong.get_node("AnimatedSprite2D").play("Idle_Right")
	amin.get_node("AnimatedSprite2D").play("Idle_Right")
	an.get_node("AnimatedSprite2D").play("Idle_Right")

	await get_tree().create_timer(0.5).timeout
	_pan_camera()

func _pan_camera():
	cam.pan_target = cam_target
	cam.state = cam.CamState.CUTSCENE_PAN
	await cam.returned_to_ampong  # waits until fully back

	await get_tree().create_timer(0.5).timeout
	start_dialog_wowbarongsai()

# ===============================
# BARONGSAI
# ===============================
func start_dialog_wowbarongsai():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Itu barongsai! Tarian singa untuk mengusir roh jahat dan membawa keberuntungan!"},
		{"name": "Amin", "emotion": 0, "text": "Gerakannya... seperti hidup!"},
		{"name": "An", "emotion": 1, "text": "Iya! Butuh latihan bertahun-tahun!"},
		{"name": "Ibu An", "text": "Baiklah, kalian jalan-jalan saja dulu, nanti kalau sudah selesai masuk kedalam rumah saja ya"},
		{"name": "An", "emotion": 1, "text": "Baik Bu"},
		{"name": "An", "emotion": 1, "text": "Ayo kita lanjut melihat yang lain! Kalau sudah, kita ke rumahku yang beratap merah."},
		{"name": "Ampong", "emotion": 1, "text": "Baiklah!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_wowbarongsai_finished, CONNECT_ONE_SHOT)

# ===============================
# BARONGSAI
# ===============================
func _on_wowbarongsai_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Jelajahi perkampungan tersebut atau pergi ke rumah An")

# ===============================
# TRIGGER - dipanggil dari EnterAnHouse.gd
# ===============================
func go_to_scene14():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 14.tscn")
