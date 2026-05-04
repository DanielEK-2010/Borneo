extends Node

@onready var music := $"../AudioStreamPlayer2D"
@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var rumah_melayu_path : NodePath
@export var here_path : NodePath
@export var item_food_ui_path : NodePath

@export var ampong_start : Vector2 = Vector2(3, 115)
@export var amin_start : Vector2 = Vector2(21, 115)
@export var an_start : Vector2 = Vector2(-15, 114)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var rumah_melayu = get_node(rumah_melayu_path)
@onready var here = get_node(here_path)
@onready var item_food_ui = get_node(item_food_ui_path)

# ===============================
#READY
# ===============================
func _ready():
	music.play()
	hitam.visible = true
	hitam.modulate.a = 1.0
	
	ampong.position = ampong_start
	amin.position = amin_start
	an.position = an_start

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING 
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

	here.visible = false

	await get_tree().create_timer(0.3).timeout
	start_dialog_opening()

# ===============================
# OPENING 
# ===============================
func start_dialog_opening():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 0, "text": "Wah.. Ini adalah Rumah Panggung?"},
		{"name": "Amin", "emotion": 1, "text": "Iya, ayo masuk!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_opening_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG OPENING
# ===============================
func _on_opening_finished():
	phase = Phase.PLAYER_CONTROL

	here.visible = true

	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Masuk ke dalam Rumah Panggung, Press e to interact with !")
	
	item_food_ui.panel_closed.connect(_on_panel_closed)

	var item1 = get_node(rumah_melayu_path)
	item1.item_interacted.connect(_on_item_interacted)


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
# TRIGGER - dipanggil dari EnterHouse.gd
# ===============================
func go_to_scene10():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 10.tscn")
