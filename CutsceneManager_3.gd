extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var spawn_position : Vector2 = Vector2(-400, 0)
@export var persimpangan_position : Vector2 = Vector2(0, 0)

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase = Phase.CUTSCENE

# ===============================
# READY
# ===============================
func _ready():
	ampong.can_move = false
	hitam.visible = true
	hitam.modulate.a = 1.0

	MusicManager.play_song(preload("res://__Liquid Flute__.mp3"))

	# Spawn dari kiri
	ampong.position = spawn_position + Vector2(0, 5)
	amin.position = spawn_position + Vector2(0, -5)

	await get_tree().process_frame
	cam.reparent(ampong)
	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in pelan
# ===============================
func start_opening():
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 4.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	_walk_to_persimpangan()

# ===============================
# AUTO-WALK DARI KIRI KE PERSIMPANGAN
# ===============================
func _walk_to_persimpangan():
	# Jalan ke kanan — tidak perlu flip
	ampong.get_node("AnimatedSprite2D").flip_h = false
	ampong.get_node("AnimatedSprite2D").play("Walk_Right")
	amin.force_play("Walk_Right", false)

	var tween = create_tween()
	tween.tween_property(ampong, "position", persimpangan_position + Vector2(0, 5), 6.0)\
		 .set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(amin, "position", persimpangan_position + Vector2(0, -5), 6.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished

	# Ampong hadap atas, Amin hadap bawah
	ampong.get_node("AnimatedSprite2D").flip_h = false
	ampong.get_node("AnimatedSprite2D").play("Idle_Up")
	amin.force_play("Idle_Down")

	await get_tree().create_timer(0.3).timeout
	start_dialog_perpisahan()

# ===============================
# DIALOG PERPISAHAN
# ===============================
func start_dialog_perpisahan():
	phase = Phase.CUTSCENE
	dialogue_ui.start_dialogue([
		{"name": "Amin", "emotion": 1, "text": "Hati-hati ya Pong, nanti tentang mancingnya infoin aja ya."},
		{"name": "Ampong", "emotion": 1, "text": "Siap boss!"},
		{"name": "Amin", "emotion": 1, "text": "Oke, sampai besok!"},
		{"name": "Ampong", "emotion": 1, "text": "Dadah Min!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_perpisahan_finished, CONNECT_ONE_SHOT)

# ===============================
# SETELAH DIALOG
# ===============================
func _on_perpisahan_finished():
	_amin_walk_away()
	await get_tree().create_timer(3.0).timeout
	_enable_player()

func _amin_walk_away():
	amin.force_play("Walk_Up")
	var tween = create_tween()
	tween.tween_property(amin, "position", amin.position + Vector2(0, -300), 3.0)\
		 .set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(amin, "modulate:a", 0.0, 2.5)
	await tween.finished
	amin.queue_free()

func _enable_player():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	quest_ui.show_quest("Pulang ke rumah")

# ===============================
# TRIGGER — dipanggil dari ExitToScene4.gd
# ===============================
func go_to_scene4():
	if phase != Phase.PLAYER_CONTROL:
		return
	ampong.can_move = false
	quest_ui.hide_quest()

	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 3.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene4.tscn")
