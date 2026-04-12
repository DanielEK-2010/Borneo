extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var nenek_ampong_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var ampong_start : Vector2 = Vector2(-146, 35)
@export var amin_start : Vector2 = Vector2(-186, 51)
@export var an_start : Vector2 = Vector2(-222, 34)
@export var nenek_ampong_start : Vector2 = Vector2(-184, 16)

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var nenek_ampong = get_node(nenek_ampong_path)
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

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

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
		{"name": "Nenek Ampong", "text": "Naik dango itu adalah ritual yang kami lakukan untuk menunjukkan syukur atas hasil panen yang berlimpah…"},
		{"name": "Nenek Ampong", "text": "Acaranya sangat meriah, ada berbagai lomba, tarian, sangat menyenangkan…"},
		{"name": "Nenek Ampong", "text": "Biasanya saat naik dango itu, kami akan membawa hasil bumi yang paling baik, seperti ketan harum, dan ayam yang gemuk"},
		{"name": "Ampong", "emotion": 1, "text": "Biasanya kami melempar seikat padi hasil panen ke dalam dango itu. Seru deh pokoknya!"},
		{"name": "An", "emotion": 1, "text": "Iya, kedengarannya seru…"},
		{"name": "Ampong", "emotion": 1, "text": "Nah, An! Kamu sudah belajar budaya Dayak! Besok kita ke rumah Amin ya!"},
		{"name": "An", "emotion": 1, "text": "...Iya... aku... mau..."},
	])
	dialogue_ui.dialogue_finished.connect(_on_tumpi_finished, CONNECT_ONE_SHOT)

func _on_tumpi_finished():
	await get_tree().create_timer(0.5).timeout
	_transition_closing()

# ===============================
# CLOSING
# ===============================
func _transition_closing():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished

	get_tree().change_scene_to_file("res://Scene 9.tscn")
