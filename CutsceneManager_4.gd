extends Node

@export var ampong_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@export var spawn_position : Vector2 = Vector2(0, -200)
@export var walk_target : Vector2 = Vector2(-80, -60)
@export var an_position : Vector2 = Vector2(80, 60)

@onready var ampong = get_node(ampong_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

enum Phase { CUTSCENE, PLAYER_CONTROL, AN_DIALOGUE, DONE }
var phase = Phase.CUTSCENE

# ===============================
# READY
# ===============================
func _ready():
	ampong.can_move = false
	hitam.visible = true
	hitam.modulate.a = 1.0

	ampong.position = spawn_position
	an.position = an_position
	
# --- BAGIAN KAMERA (Sama dengan Scene 3 + Limit) ---
	await get_tree().process_frame
	if cam:
		cam.reparent(ampong)
		cam.position = Vector2.ZERO
		
		# Setting limit agar kamera tidak keluar map 512x512
		cam.limit_left = 0
		cam.limit_top = 0
		cam.limit_right = 512
		cam.limit_bottom = 512
# --------------------------------------------------

	an.get_node("AnimatedSprite2D").flip_h = false
	an.get_node("AnimatedSprite2D").play("Idle_Right")

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in
# ===============================
func start_opening():
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	_ampong_walk_to_target()

# ===============================
# AMPONG JALAN OTOMATIS
# ===============================
func _ampong_walk_to_target():
	ampong.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(ampong, "position", walk_target, 5.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished

	ampong.get_node("AnimatedSprite2D").flip_h = false
	ampong.get_node("AnimatedSprite2D").play("Idle_Right")

	await get_tree().create_timer(0.5).timeout

	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Eh? Ada orang di sana..."},
	])
	dialogue_ui.dialogue_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)

func _on_intro_finished():
	_enable_player()

# ===============================
# PLAYER CONTROL
# ===============================
func _enable_player():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	quest_ui.show_quest("Dekati orang di tepi sungai")

# ===============================
# DIPANGGIL DARI An.gd SAAT INTERACT
# ===============================
func on_an_interacted():
	if phase != Phase.PLAYER_CONTROL:
		return
	phase = Phase.AN_DIALOGUE
	ampong.can_move = false
	quest_ui.hide_quest()

	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Hei! Kamu yang tadi kan?"},
		{"name": "??",     "text": "Jangan… Jangan dekat-dekat aku…"},
		{"name": "Ampong", "text": "Aku cuma mau temenan!"},
		{"name": "??",     "text": "Jangan… Nanti kamu juga bakal jauhin aku… Aku ini orang aneh…"},
		{"name": "Ampong", "text": "Ga! Ga bakal. Kok kamu nangis? Jangan nangis, ayo main!"},
		{"name": "??",     "text": "Kamu kenapa sih…?"},
		{"name": "Ampong", "text": "Besok ya! Kamu harus ikut. Karena kamu suka sungai dan kami juga mau mancing, besok harus ada di sini lagi!"},
		{"name": "??",     "text": "…"},
	])
	dialogue_ui.dialogue_finished.connect(_on_an_dialogue_finished, CONNECT_ONE_SHOT)

func _on_an_dialogue_finished():
	_an_runs()

# ===============================
# AN PERGI — lari ke bawah
# ===============================
func _an_runs():
	an.get_node("AnimatedSprite2D").flip_h = false
	an.get_node("AnimatedSprite2D").play("Walk_Down")

	var tween = create_tween()
	tween.tween_property(an, "position", an.position + Vector2(0, 300), 4.0)\
		 .set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(an, "modulate:a", 0.0, 3.5)
	await tween.finished
	an.queue_free()

	await get_tree().create_timer(0.5).timeout

	dialogue_ui.start_dialogue([
		{"name": "Ampong", "text": "Yah, dia lari…"},
		{"name": "Ampong", "text": "Mungkin dia pulang. Besok ketemu lagi deh!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_ending_finished, CONNECT_ONE_SHOT)

# ===============================
# FADE OUT + TEKS KEESOKAN HARINYA
# ===============================
func _on_ending_finished():
	phase = Phase.DONE
	hitam.modulate.a = 0.0
	hitam.visible = true

	# Fade ke hitam
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished

	# Layar hitam diam sebentar
	await get_tree().create_timer(1.0).timeout

	# Tampilkan teks di tengah layar
	_show_next_day_text()

func _show_next_day_text():
	var label = Label.new()
	label.text = "Keesokan harinya..."
	label.add_theme_font_size_override("font_size", 32)
	label.set_anchors_preset(Control.PRESET_CENTER)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.modulate = Color(1, 1, 1, 0)
	add_child(label)

	# Fade in teks
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 1.0, 1.5)
	await tween.finished

	await get_tree().create_timer(2.0).timeout

	# Fade out teks
	var tween2 = create_tween()
	tween2.tween_property(label, "modulate:a", 0.0, 1.0)
	await tween2.finished

	label.queue_free()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://Scene5.tscn")
