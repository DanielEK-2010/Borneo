extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var exit_kitchen_path : NodePath

@export var ampong_spawn : Vector2 = Vector2(-250, -6)
@export var ampong_target : Vector2 = Vector2(41, -23)
@export var amin_spawn : Vector2 = Vector2(-159, -6)
@export var amin_target : Vector2 = Vector2(41, -3)
@export var an_spawn : Vector2 = Vector2(-159, -6)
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
@onready var exit_kitchen = get_node(exit_kitchen_path)

# ===============================
#READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	MusicManager.play_song(preload("res://Sugar Timer Dash.mp3.mpeg.mp3"))

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn

	cam.position = Vector2.ZERO

	exit_kitchen.get_node("CollisionShape2D").disabled = true

	await get_tree().create_timer(0.3).timeout

	# Check if returning from minigame
	if Global2.returning_from_minigame:
		Global2.returning_from_minigame = false  # reset flag
		_transition_minigame2()                  # skip opening, go straight to post-minigame
	else:
		start_opening()                          # normal first-time opening

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	ampong.get_node("AnimatedSprite2D").play("Idle_Right")
	amin.get_node("AnimatedSprite2D").play("Idle_Up")
	an.get_node("AnimatedSprite2D").play("Idle_Up")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	ampong.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ampong.get_node("AnimatedSprite2D").play("Idle_Right")

	amin.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween2 = create_tween()
	tween2.tween_property(amin, "position", amin_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	amin.get_node("AnimatedSprite2D").play("Idle_Right")

	an.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween3 = create_tween()
	tween3.tween_property(an, "position", an_target, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween3.finished

	an.get_node("AnimatedSprite2D").play("Idle_Right")

	await get_tree().create_timer(0.3).timeout
	start_dialog_openingg()

# ===============================
# DIALOG OPENINGG
# ===============================
func start_dialog_openingg():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 1, "text": "Baiklah, mari mulai memasak!!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_openingg_finished, CONNECT_ONE_SHOT)

func _on_openingg_finished():
	await get_tree().create_timer(0.5).timeout
	_transition_minigame()

# ===============================
# TRANSITION MINIGAME
# ===============================
func _transition_minigame():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished
	get_tree().change_scene_to_file("res://Minigame Cooking.tscn")  # ← go to minigame

# ===============================
# TRANSITION MINIGAME2
# ===============================
func _transition_minigame2():
	# Move characters to their correct positions first!
	ampong.position = ampong_target
	amin.position = amin_target
	an.position = an_target

	ampong.get_node("AnimatedSprite2D").play("Idle_Right")
	amin.get_node("AnimatedSprite2D").play("Idle_Right")
	an.get_node("AnimatedSprite2D").play("Idle_Right")

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.5).timeout
	start_dialog_selesai()
# ===============================
# DIALOG WELL WELL WELL
# ===============================
func start_dialog_selesai():
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "emotion": 0, "text": "Yang ini dulu, kemudian ini…"},
		{"name": "Amin", "emotion": 2, "text": "Jangan terlalu lama, nanti gosong!"},
		{"name": "Ampong", "emotion": 1, "text": "Iya ini udah di keluarin..! Yes! Udah jadi, ayo bawa ke nenek!",
		"popup": preload("res://Tumpi.webp")}
	])
	dialogue_ui.dialogue_finished.connect(_on_selesai_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_selesai_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	an.start_follow()
	quest_ui.show_quest("Bawa tumpi kembali kepada nenek")
	exit_kitchen.get_node("CollisionShape2D").disabled = false

# ===============================
# TRIGGER - dipanggil dari ExitKitchen.gd
# ===============================
func go_to_scene8b():
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 8b.tscn")
