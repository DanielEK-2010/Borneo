extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var ampong_start : Vector2 = Vector2(-25, 0)
@export var amin_start : Vector2 = Vector2(25, 0)
@export var an_spawn : Vector2 = Vector2(0, 160)
@export var an_target : Vector2 = Vector2(0, 25)
@export var an_target2 : Vector2 = Vector2(0, 161)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = ampong_start
	amin.position = amin_start
	an.position = an_spawn

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING 
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Down")
	amin.get_node("AnimatedSprite2D").play("Idle_Down")
	an.get_node("AnimatedSprite2D").play("Idle_Up")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	start_dialog_opening()

# ===============================
# OPENING 
# ===============================
func start_dialog_opening():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 3, "text": "Kok An belum datang ya?"},
		{"name": "Amin", "emotion": 3, "text": "Dia baik-baik saja kan? Jangan-jangan..."},
		{"name": "An", "emotion": 1, "text": "Ampong! Amin!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_opening_finished, CONNECT_ONE_SHOT)

func _on_opening_finished():
	await get_tree().create_timer(0.5).timeout
	_an_datang()

# ===============================
# AN DATANG
# ===============================
func _an_datang():
	an.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween = create_tween()
	tween.tween_property(an, "position", an_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")

	await get_tree().create_timer(0.5).timeout
	start_dialog_lanjutan()

# ===============================
# DIALOG LANJUTAN
# ===============================
func start_dialog_lanjutan():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Maaf aku terlambat!"},
		{"name": "Amin", "emotion": 1, "text": "An! Kamu... kamu cantik sekali!"},
		{"name": "Ampong", "emotion": 1, "text": "Wah... bajumu... indah banget!"},
		{"name": "An", "emotion": 1, "text": "Ini cheongsam. Baju tradisional Tionghoa.."},
		{"name": "An", "emotion": 1, "text": "Hari ini... Imlek. Tahun Baru Tionghoa"},
		{"name": "Ampong", "emotion": 1, "text": "Imlek?! Wah, pasti seru!"},
		{"name": "An", "emotion": 1, "text": "..."}
	])
	dialogue_ui.dialogue_finished.connect(_on_lanjutan_finished, CONNECT_ONE_SHOT)

func _on_lanjutan_finished():
	await get_tree().create_timer(0.5).timeout
	start_dialog_jangan_nangis_pls()

# ===============================
# DIALOG JANGAN NANGIS PLS
# ===============================
func start_dialog_jangan_nangis_pls():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Kalian berdua... sudah menunjukkan budaya kalian kepadaku.."},
		{"name": "An", "emotion": 3, "text": "Kalian... menerimaku... walaupun aku berbeda."},
		{"name": "An", "emotion": 1, "text": "Sekarang... giliran aku. Aku ingin... kalian melihat budayaku. Aku ingin... berbagi warnaku dengan kalian.."},
		{"name": "Amin", "emotion": 3, "text": "An..."},
		{"name": "An", "emotion": 1, "text": "Aku ingin mengajak kalian... ke festival Imlek di perkampunganku. Mau... ikut?"},
		{"name": "Ampong", "emotion": 1, "text": "Tentu saja! Kami sudah tidak sabar!"},
		{"name": "An", "emotion": 1, "text": "Ayo, ikut aku"}
	])
	dialogue_ui.dialogue_finished.connect(_on_jangan_nangis_pls_finished, CONNECT_ONE_SHOT)
	
func _on_jangan_nangis_pls_finished():
	await get_tree().create_timer(0.5).timeout
	_ikut_an()

# ===============================
# AYO IKUT AN
# ===============================
func _ikut_an():
	an.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(an, "position", an_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	an.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.5).timeout
	_ikut_an2()

# ===============================
# SETELAH IKUT AN
# ===============================
func _ikut_an2():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	quest_ui.show_quest("Ikuti An")

# ===============================
# TRIGGER - dipanggil dari EnterHouse.gd
# ===============================
func go_to_scene13():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 13.tscn")
