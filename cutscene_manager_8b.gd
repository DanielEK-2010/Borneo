extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var nenek_ampong_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var confirm_ui_path : NodePath
@export var continue_scene_path : NodePath
@export var item_food_ui_path : NodePath
@export var manok_pansoh_path : NodePath
@export var tumpi_path : NodePath
@export var king_baba_path : NodePath
@export var king_bibinge_path : NodePath
@export var npc_kingbaba_path : NodePath
@export var npc_kingbaba2_path : NodePath
@export var npc_kingbibinge_path : NodePath
@export var king_bibinge2_path : NodePath
@export var king_bibinge3_path : NodePath
@export var npc_kingbibinge2_path : NodePath
@export var king_bibinge4_path : NodePath
@export var king_baba2_path : NodePath
@export var king_baba3_path : NodePath
@export var king_baba4_path : NodePath
@export var here_path : NodePath
@export var here2_path : NodePath
@export var here3_path : NodePath
@export var here4_path : NodePath

@export var ampong_start : Vector2 = Vector2(-146, 35)
@export var amin_start : Vector2 = Vector2(-186, 51)
@export var an_start : Vector2 = Vector2(-222, 34)
@export var nenek_ampong_start : Vector2 = Vector2(-184, 16)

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
@onready var confirm_ui = get_node(confirm_ui_path)
@onready var continue_scene = get_node(continue_scene_path)
@onready var yes_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/Yes")
@onready var no_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/No")
@onready var item_food_ui = get_node(item_food_ui_path)
@onready var npc_kingbaba = get_node(npc_kingbaba_path)
@onready var npc_kingbaba2 = get_node(npc_kingbaba2_path)
@onready var npc_kingbibinge = get_node(npc_kingbibinge_path)
@onready var king_bibinge2 = get_node(king_bibinge2_path)
@onready var king_bibinge3 = get_node(king_bibinge3_path)
@onready var npc_kingbibinge2 = get_node(npc_kingbibinge2_path)
@onready var king_bibinge4 = get_node(king_bibinge4_path)
@onready var king_baba2 = get_node(king_baba2_path)
@onready var king_baba3 = get_node(king_baba3_path)
@onready var king_baba4 = get_node(king_baba4_path)
@onready var here = get_node(here_path)
@onready var here2 = get_node(here2_path)
@onready var here3 = get_node(here3_path)
@onready var here4 = get_node(here4_path)


# ===============================
#READY
# ===============================
func _ready():
	print(get_children())
	hitam.visible = true
	hitam.modulate.a = 1.0
	confirm_ui.visible = false

	MusicManager.stop_music()

	yes_button.pressed.connect(_on_confirm_yes)
	no_button.pressed.connect(_on_confirm_no)
	print("buttons connected!")

	ampong.position = ampong_start
	amin.position = amin_start
	an.position = an_start
	nenek_ampong.position = nenek_ampong_start

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()
# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Left")
	amin.get_node("AnimatedSprite2D").play("Idle_Up")
	an.get_node("AnimatedSprite2D").play("Idle_Right")
	nenek_ampong.get_node("AnimatedSprite2D").play("Idle_Down")
	npc_kingbaba.get_node("AnimatedSprite2D").play("Idle_Down")
	npc_kingbaba2.get_node("AnimatedSprite2D").play("default")
	npc_kingbibinge.get_node("AnimatedSprite2D").play("Idle_Down")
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

	confirm_ui.visible = false
	here.visible = false
	here2.visible = false
	here3.visible = false
	here4.visible = false

	await get_tree().create_timer(0.3).timeout
	start_dialog_tumpi()

# ===============================
# DIALOG TUMPI
# ===============================
func start_dialog_tumpi():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 1, "text": "Gimana nek? Saya udah jago kan??"},
		{"name": "Nenek Ampong", "text": "Iya Ampong, enak banget…"},
		{"name": "Ampong", "emotion": 1, "text": "Hore! Lain kali saya akan coba masak yang lain lagi!"},
		{"name": "Ampong", "emotion": 0, "text": "Oh iya Nek, kita mulai siap-siap Naik Dango kapan ya nek?"},
		{"name": "Nenek Ampong", "text": "Sebentar lagi akan dilakukan, kamu sangat tidak sabar ya…"},
		{"name": "An", "emotion": 0, "text": "Maaf nek… Naik dango itu untuk apa?"},
		{"name": "Nenek Ampong", "text": "Ah, nenek senang sekali ada yang bertanya."},
		{"name": "Nenek Ampong", "text": "Naik dango itu adalah ritual yang kami lakukan untuk menunjukkan syukur atas hasil panen yang berlimpah…",
		"popup": preload("res://Naik Dango1.jpg")},
		{"name": "Nenek Ampong", "text": "Acaranya sangat meriah, ada berbagai lomba, tarian, sangat menyenangkan…",
		"popup": preload("res://Naik Dango3.jpg")},
		{"name": "Nenek Ampong", "text": "Biasanya saat naik dango itu, kami akan membawa hasil bumi yang paling baik, seperti ketan harum, dan ayam yang gemuk",
		"popup": preload("res://Naik Dango2.jpeg")},
		{"name": "Ampong", "emotion": 1, "text": "Biasanya kami melempar seikat padi hasil panen ke dalam dango itu. Seru deh pokoknya!"},
		{"name": "An", "emotion": 1, "text": "Iya, kedengarannya seru…"},
		{"name": "Ampong", "emotion": 1, "text": "Nah, An! Kamu sudah belajar budaya Dayak! Besok kita ke rumah Amin ya!"},
		{"name": "An", "emotion": 1, "text": "...Iya... aku... mau..."},
		{"name": "Ampong", "emotion": 1, "text": "Kalau mau lanjut jalan-jalan disini juga tidak apa-apa, siapa tahu kamu masih mau lihat-lihat hehe"}
	])
	dialogue_ui.dialogue_finished.connect(_on_tumpi_finished, CONNECT_ONE_SHOT)

# ===============================
# CLOSING
# ===============================
func _on_tumpi_finished():
	print("_on_tumpi_finished called!")
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Jelajahi rumah Radank, Press e to interact with !")

	here.visible = true
	here2.visible = true
	here3.visible = true
	here4.visible = true

	item_food_ui.panel_closed.connect(_on_panel_closed)

	var item1 = get_node(manok_pansoh_path)
	item1.item_interacted.connect(_on_item_interacted)

	var item2 = get_node(tumpi_path)
	item2.item_interacted.connect(_on_item_interacted)

	var item3 = get_node(king_baba_path)
	item3.item_interacted.connect(_on_item_interacted)

	var item4 = get_node(king_bibinge_path)
	item4.item_interacted.connect(_on_item_interacted)

func _on_item_interacted(item_name, description, texture):
	print("_on_item_interacted called! ", item_name)
	if phase != Phase.PLAYER_CONTROL:
		print("returning early! phase is: ", phase)
		return
	print("item_food_ui is: ", item_food_ui)
	print("calling show_item")
	item_food_ui.show_item(item_name, description, texture)
	ampong.can_move = false

func _on_panel_closed():
	ampong.can_move = true
# ===============================
# TRIGGER - dipanggil dari ContinueScene.gd
# ===============================
func go_to_scene9():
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

	get_tree().change_scene_to_file("res://Scene 9.tscn")

func _on_confirm_no():
	print("NO CLICKED")
	get_node(dialogue_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	get_node(quest_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	confirm_ui.visible = false
	ampong.can_move = true
	continue_scene.reset_trigger()
