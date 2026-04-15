extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var ibu_amin_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var exit_to_beranda_path : NodePath
@export var confirm_ui_path: NodePath

@export var ampong_spawn : Vector2 = Vector2(0, 144)
@export var ampong_target : Vector2 = Vector2(0, 107)
@export var ampong_target2 : Vector2 = Vector2(-78, 65)
@export var amin_spawn : Vector2 = Vector2(0, 160)
@export var amin_target : Vector2 = Vector2(16, 112)
@export var amin_target2 : Vector2 = Vector2(-78, 105)
@export var an_spawn : Vector2 = Vector2(0, 160)
@export var an_target : Vector2 = Vector2(-16, 111)
@export var an_target2 : Vector2 = Vector2(-78, 84)
@export var an_target3 : Vector2 = Vector2(-85, -137)
@export var an_target4 : Vector2 = Vector2(-17, 79)
@export var ibu_amin_start : Vector2 = Vector2(0, 0)
@export var ibu_amin_target : Vector2 = Vector2(-16, 89)
@export var ibu_amin_target2 : Vector2 = Vector2(-77, 44)
@export var ibu_amin_target3 : Vector2 = Vector2(-85, -137)
@export var ibu_amin_target4 : Vector2 = Vector2(0, 67)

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
@onready var exit_to_beranda = get_node(exit_to_beranda_path)
@onready var confirm_ui = get_node(confirm_ui_path)
@onready var yes_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/Yes")
@onready var no_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/No")

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	confirm_ui.visible = false

	print("yes_button: ", yes_button)  # ← add
	print("no_button: ", no_button)    # ← add

	yes_button.pressed.connect(_on_confirm_yes)
	no_button.pressed.connect(_on_confirm_no)

	print("buttons connected!")      

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn
	ibu_amin.position = ibu_amin_start

	an.switch_costume(false)

	cam.position = Vector2.ZERO

	exit_to_beranda.get_node("CollisionShape2D").disabled = true

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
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
	
	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.3).timeout
	start_dialog_openingg()

# ===============================
# DIALOG OPENINGG
# ===============================
func start_dialog_openingg():
	dialogue_ui.start_dialogue([
		{"name": "Ibu Amin", "text": "Assalamualaikum! Masuk, masuk!"},
		{"name": "Amin", "emotion": 0, "text": "Wa'alaikumsalam"},
	])
	dialogue_ui.dialogue_finished.connect(_on_openingg_finished, CONNECT_ONE_SHOT)

func _on_openingg_finished():
	await get_tree().create_timer(0.5).timeout
	_ibu_amin_datang()

# ===============================
# NENEK AMPONG BERJALAN MENDEKATI AN
# ===============================
func _ibu_amin_datang():
	ibu_amin.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(ibu_amin, "position", ibu_amin_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	await get_tree().create_timer(0.5).timeout
	start_dialog_startup()

# ===============================
# DIALOG RUMAH PANJANG 2
# ===============================
func start_dialog_startup():
	dialogue_ui.start_dialogue([
		{"name": "Ibu Amin", "text": "Wah, ini pasti An yang Amin ceritakan tiap hari!"},
		{"name": "An", "emotion": 0, "text": "Ma... maaf... mengganggu..."},
		{"name": "Ibu Amin", "text": "Tidak mengganggu sama sekali, sayang. Ibu sudah tidak sabar ingin bertemu denganmu."},
		{"name": "An", "emotion": 2, "text": "Amin... cerita tentang... aku?"},
		{"name": "Amin", "emotion": 0, "text": "Iya... Aku bilang ke Ibu... aku punya teman baru yang... sangat spesial."},
		{"name": "Ibu Amin", "text": "Amin bilang kamu anak yang baik hati dan pemberani."},
		{"name": "An", "emotion": 0, "text": "Pem... pemberani? Tapi... aku... penakut..."},
		{"name": "Amin", "emotion": 0, "text": "An, kamu sudah berani datang kemarin walaupun takut. Itu... adalah keberanian sejati."},
		{"name": "An", "emotion": 3, "text": "..."}
	])
	dialogue_ui.dialogue_finished.connect(_on_startup_finished, CONNECT_ONE_SHOT)

func _on_startup_finished():
	await get_tree().create_timer(0.5).timeout
	start_dialog_nangis_kah()

# ===============================
# JALAN JALAN
# ===============================
func start_dialog_nangis_kah():
	dialogue_ui.start_dialogue([
		{"name": "Ibu Amin", "text": "Anak manis... jangan menangis. Ibu tau... kamu sudah berjuang keras selama ini, kan?"},
		{"name": "An", "emotion": 3, "text": "..."},
		{"name": "Ibu Amin", "text": "Sekarang kamu tidak perlu berjuang sendirian lagi. Kamu punya kami. Kamu punya... rumah di sini."},
		{"name": "Ibu Amin", "text": "..."},
		{"name": "Ibu Amin", "text": "Ibu juga ada hadiah untuk kamu."},
		{"name": "An", "emotion": 3, "text": "Ha... hadiah? Untuk... aku?"},
		{"name": "Ibu Amin", "text": "Ini baju kurung. Ibu buat sendiri untuk kamu. Ibu harap... kamu mau pakai.",
		"popup": preload("res://Ampong Picture 2.png")},
		{"name": "An", "emotion": 3, "text": "Ke... kenapa... Ibu baik sekali... pada aku? Padahal... kita baru kenal..."},
		{"name": "Ibu Amin", "text": "Karena kamu spesial, An. Dan... teman Amin adalah keluarga kami. Coba kamu pakai dulu. Sini Ibu bawa ke ruang ganti"}
	])
	dialogue_ui.dialogue_finished.connect(_on_nangis_kah_finished, CONNECT_ONE_SHOT)

func _on_nangis_kah_finished():
	await get_tree().create_timer(0.5).timeout
	minigame_transition()

# ===============================
# MINIGAME TRANSITION
# ===============================
func minigame_transition():
	ibu_amin.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween1 = create_tween()
	tween1.tween_property(ibu_amin, "position", ibu_amin_target3, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Up")

	an.get_node("AnimatedSprite2D").play("Walk_Up")

	var tween2 = create_tween()
	tween2.tween_property(an, "position", an_target3, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished
	minigame_transition2()

# ===============================
# MINIGAME TRANSITION2
# ===============================
func minigame_transition2():
	an.switch_costume(true)

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ibu_amin.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween1 = create_tween()
	tween1.tween_property(ibu_amin, "position", ibu_amin_target4, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ibu_amin.get_node("AnimatedSprite2D").play("Idle_Down")

	an.get_node("AnimatedSprite2D").play("Walk_Down_2")

	var tween2 = create_tween()
	tween2.tween_property(an, "position", an_target4, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	an.get_node("AnimatedSprite2D").play("Idle_Down_2")

	await get_tree().create_timer(0.5).timeout
	start_dialog_wow()

# ===============================
# DIALOG WOW
# ===============================
func start_dialog_wow():
	dialogue_ui.start_dialogue([
		{"name": "Amin", "emotion": 1, "text": "Cantik ya..."},
		{"name": "Ampong", "emotion": 1, "text": "Iya. An... cocok dengan semua budaya."},
		{"name": "Ibu Amin", "text": "Lihat... kamu cantik sekali, sayang."},
		{"name": "An", "emotion": 1, "text": "Aku... cantik...?"},
		{"name": "Ibu Amin", "text": "Selalu cantik, sayang. Dari dulu."},
		{"name": "Ibu Amin", "text": "Kalian pergi ke beranda dulu ya, nanti kita makan bersama disana"},
		{"name": "Amin", "emotion": 1, "text": "Baik Bu, yuk ke beranda!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_wow_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_wow_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Pergi ke beranda")
	exit_to_beranda.get_node("CollisionShape2D").disabled = false
# ===============================
# TRIGGER - dipanggil dari ExitToKitchen.gd
# ===============================
func go_to_scene11():
	if phase != Phase.PLAYER_CONTROL:
		return  # Don't trigger during cutscene

	ampong.can_move = false
# Disable mouse on ALL possible blocking UIs
	get_node(dialogue_ui_path).process_mode = Node.PROCESS_MODE_DISABLED
	get_node(quest_ui_path).process_mode = Node.PROCESS_MODE_DISABLED

	confirm_ui.visible = true

func _on_confirm_yes():
	print("YES CLICKED")   # ← add this
	get_node(dialogue_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	get_node(quest_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	confirm_ui.visible = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 11.tscn")

func _on_confirm_no():
	print("NO CLICKED")
	get_node(dialogue_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	get_node(quest_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	confirm_ui.visible = false
	ampong.can_move = true
	exit_to_beranda.reset_trigger()
