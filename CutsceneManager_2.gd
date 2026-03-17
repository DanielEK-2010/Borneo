extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var camera = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)

enum Phase { INTRO_DIALOGUE, PLAYER_CONTROL, AN_DIALOGUE, DONE }
var phase = Phase.INTRO_DIALOGUE

func _ready():
	ampong.can_move = false
	dialogue_ui.dialogue_finished.connect(_on_dialogue_finished)
	await get_tree().create_timer(0.3).timeout
	_start_intro()

func _start_intro():
	phase = Phase.INTRO_DIALOGUE
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Amin, lihat sungainya! Indah banget pagi ini!"},
		{"name": "Amin",   "text": "Iya, Kapuas emang selalu tenang..."},
		{"name": "Ampong", "text": "Besok mancing yuk! Lagi air pasang, pasti banyak ikan!"},
		{"name": "Amin",   "text": "Memangnya kamu sudah izin sama ibu kamu?"},
		{"name": "Ampong", "text": "Ya… Belum sih… Nanti aku izin deh!"},
		{"name": "Amin",   "text": "Lihat, siapa itu? Berdirinya tepi sekali! Ayo datangi dia!"},
		{"name": "Ampong", "text": "Ya! Kita harus memberitahunya, Min…"},
	])

func _on_dialogue_finished():
	match phase:
		Phase.INTRO_DIALOGUE:
			_pan_to_an()
		Phase.AN_DIALOGUE:
			_an_runs()

func _pan_to_an():
	camera.pan_to(an.global_position)
	await _wait_for_camera_hold()
	await get_tree().create_timer(1.0).timeout
	camera.return_to_player()
	await _wait_for_camera_follow()
	_enable_player()

func _enable_player():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	quest_ui.show_quest("Dekati anak perempuan di ujung jembatan")

# Dipanggil dari An.gd saat player interact
func on_an_interacted():
	if phase != Phase.PLAYER_CONTROL:
		return
	phase = Phase.AN_DIALOGUE
	ampong.can_move = false
	quest_ui.hide_quest()
	dialogue_ui.start_dialogue([
		{"name": "??",     "text": "Jangan… Jangan dekat-dekat aku…"},
		{"name": "Ampong", "text": "Aku cuma mau temenan!"},
		{"name": "??",     "text": "Jangan… Nanti kamu juga bakal jauhin aku… Aku ini orang aneh…"},
		{"name": "Ampong", "text": "Ga! Ga bakal. Kok kamu nangis? Jangan nangis, ayo main!"},
	])

func _an_runs():
	phase = Phase.DONE
	an.run_away()
	await get_tree().create_timer(0.5).timeout
	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Yah, dia lari Min…"},
		{"name": "Amin",   "text": "Kamu juga kenapa teriak sih?"},
		{"name": "Ampong", "text": "Mungkin dia pulang, kita lanjut aja yuk."},
	])
	dialogue_ui.dialogue_finished.connect(_go_to_next_scene, CONNECT_ONE_SHOT)

func _go_to_next_scene():
	get_tree().change_scene_to_file("res://scenes/Scene3.tscn")

func _wait_for_camera_hold() -> void:
	while camera.state != camera.CamState.CUTSCENE_HOLD:
		await get_tree().process_frame

func _wait_for_camera_follow() -> void:
	while camera.state != camera.CamState.FOLLOW:
		await get_tree().process_frame
