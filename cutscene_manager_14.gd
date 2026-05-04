extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath
@export var confirm_ui_path : NodePath
@export var illustration_path : NodePath
@export var ibu_an_path : NodePath
@export var ayah_an_path : NodePath
@export var npc1_path : NodePath
@export var npc1a_path : NodePath
@export var npc1a2_path : NodePath
@export var here_path : NodePath
@export var here2_path : NodePath
@export var here3_path : NodePath
@export var here4_path : NodePath
@export var here5_path : NodePath
@export var here6_path : NodePath
@export var here7_path : NodePath
@export var chongsam_path : NodePath
@export var zhongsan_path : NodePath
@export var kue_keranjang_path : NodePath
@export var choi_pan_path : NodePath
@export var lek_tau_suan_path : NodePath
@export var kue_bulan_path : NodePath
@export var item_food_ui_path : NodePath
@export var rumah_tulou_path : NodePath

@export var ampong_spawn : Vector2 = Vector2(0, 255)
@export var ampong_target : Vector2 = Vector2(0, 219)
@export var ampong_target2 : Vector2 = Vector2(59, 219)
@export var ampong_spawn2 : Vector2 = Vector2(-63, 95)
@export var amin_spawn : Vector2 = Vector2(0, 270)
@export var amin_target : Vector2 = Vector2(-17, 227)
@export var amin_target2 : Vector2 = Vector2(34, 217)
@export var amin_spawn2 : Vector2 = Vector2(-91, 67)
@export var an_spawn : Vector2 = Vector2(0, 270)
@export var an_target : Vector2 = Vector2(17, 226)
@export var an_target2 : Vector2 = Vector2(81, 213)
@export var an_spawn2 : Vector2 = Vector2(-100, 95)

enum Phase { CUTSCENE, PLAYER_CONTROL }
var phase: Phase = Phase.CUTSCENE

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)
@onready var confirm_ui = get_node(confirm_ui_path)
@onready var yes_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/Yes")
@onready var no_button = confirm_ui.get_node("PanelContainer/VBoxContainer/HBoxContainer/No")
@onready var illustration = get_node(illustration_path)
@onready var ibu_an = get_node(ibu_an_path)
@onready var ayah_an = get_node(ayah_an_path)
@onready var npc1 = get_node(npc1_path)
@onready var npc1a = get_node(npc1a_path)
@onready var npc1a2 = get_node(npc1a2_path)
@onready var here = get_node(here_path)
@onready var here2 = get_node(here2_path)
@onready var here3 = get_node(here3_path)
@onready var here4 = get_node(here4_path)
@onready var here5 = get_node(here5_path)
@onready var here6 = get_node(here6_path)
@onready var here7 = get_node(here7_path)
@onready var kue_keranjang = get_node(kue_keranjang_path)
@onready var choi_pan = get_node(choi_pan_path)
@onready var lek_tau_suan = get_node(lek_tau_suan_path)
@onready var kue_bulan = get_node(kue_bulan_path)
@onready var item_food_ui = get_node(item_food_ui_path)
@onready var rumah_tulou = get_node(rumah_tulou_path)

@export var writing_scene : PackedScene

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
	var an_area = an.get_node("InteractArea")  # adjust path to your actual Area2D node
	an_area.body_entered.connect(_on_an_area_entered)   

	here.visible = false
	here2.visible = false
	here3.visible = false
	here4.visible = false
	here5.visible = false
	here6.visible = false
	here7.visible = false

	ampong.position = ampong_spawn
	amin.position = amin_spawn
	an.position = an_spawn

	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
#OPENING - fade in langsung tanpa narasi
# ===============================
func start_opening():
	ibu_an.get_node("AnimatedSprite2D").play("Idle_Right")

	npc1.get_node("AnimatedSprite2D").flip_h = true
	npc1.get_node("AnimatedSprite2D").play("Idle_Right")

	ayah_an.get_node("AnimatedSprite2D").play("Idle_Down")
	npc1a.get_node("AnimatedSprite2D").play("Idle_Up")
	npc1a2.get_node("AnimatedSprite2D").play("Idle_Right")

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

	await get_tree().create_timer(0.3).timeout
	start_dialog_makanan()

# ===============================
# DIALOG RUMAH PANJANG
# ===============================
func start_dialog_makanan():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Selamat datang dirumah ku, ayo ikut aku!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_makanan_finished, CONNECT_ONE_SHOT)

func _on_makanan_finished():
	await get_tree().create_timer(0.5).timeout
	_comeherefood()

# ===============================
# NENEK AMPONG BERJALAN MENDEKATI AN
# ===============================
func _comeherefood():
	an.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween = create_tween()
	tween.tween_property(an, "position", an_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished

	an.get_node("AnimatedSprite2D").play("Idle_Up")

	ampong.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween1 = create_tween()
	tween1.tween_property(ampong, "position", ampong_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween1.finished

	ampong.get_node("AnimatedSprite2D").play("Idle_Up")

	amin.get_node("AnimatedSprite2D").play("Walk_Right")

	var tween2 = create_tween()
	tween2.tween_property(amin, "position", amin_target2, 3.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween2.finished

	amin.get_node("AnimatedSprite2D").play("Idle_Up")

	await get_tree().create_timer(0.5).timeout
	start_dialog_makan_makan()

# ===============================
# DIALOG MAKAN MAKAN
# ===============================
func start_dialog_makan_makan():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Ini kue keranjang, melambangkan peningkatan kehidupan.",
		"popup": preload("res://Kue Keranjang.webp")},
		{"name": "An", "emotion": 1, "text": "Ini kue bulan untuk kebersamaan.",
		"popup": preload("res://Kue Bulan Ponti.webp")},
		{"name": "An", "emotion": 1, "text": "Ini lek tau suan yang terbuat dari kacang hijau yang telah dikupas.",
		"popup": preload("res://Lek Tau Suan.jpg")},
		{"name": "An", "emotion": 1, "text": "Dan ini... choi pan! Yang berasal dari bahasa Hakka yang artinya [i]kue berisi sayuran[/i]",
		"popup": preload("res://Choi Pan2.webp")},
		{"name": "Ampong", "emotion": 1, "text": "Enak! Lembut!"},
		{"name": "An", "emotion": 1, "text": "Makanlah yang banyak! Akan kuceritakan yang lain"},
		{"name": "An", "emotion": 1, "text": "Kalau mau, kalian juga boleh lihat-lihat rumahku!"}
	])
	dialogue_ui.dialogue_finished.connect(_on_makan_makan_finished, CONNECT_ONE_SHOT)

# ===============================
# PLAYER CONTROL
# ===============================
func _on_makan_makan_finished():
	phase = Phase.PLAYER_CONTROL
	ampong.can_move = true
	amin.start_follow()
	quest_ui.show_quest("Jelajahi rumah An. Bicaralah kepada An jika sudah selesai, Press e to interact with !")
	
	here.visible = true
	here2.visible = true
	here3.visible = true
	here4.visible = true
	here5.visible = true
	here6.visible = true
	here7.visible = true

	item_food_ui.panel_closed.connect(_on_panel_closed)

	var item1 = get_node(chongsam_path)
	item1.item_interacted.connect(_on_item_interacted)

	var item2 = get_node(zhongsan_path)
	item2.item_interacted.connect(_on_item_interacted)

	var item3 = get_node(kue_keranjang_path)
	item3.item_interacted.connect(_on_item_interacted)

	var item4 = get_node(choi_pan_path)
	item4.item_interacted.connect(_on_item_interacted)

	var item5 = get_node(lek_tau_suan_path)
	item5.item_interacted.connect(_on_item_interacted)

	var item6 = get_node(kue_bulan_path)
	item6.item_interacted.connect(_on_item_interacted)

	var item7 = get_node(rumah_tulou_path)
	item7.item_interacted.connect(_on_item_interacted)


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
# INTERACTION
# ===============================
func _on_an_area_entered(body):
	if body == ampong:  # or however you reference the player
		on_an_interacted()

func on_an_interacted():
	if phase != Phase.PLAYER_CONTROL:
		return
	ampong.can_move = false
	quest_ui.hide_quest()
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
	_transition2()

func _on_confirm_no():
	print("NO CLICKED")
	get_node(dialogue_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	get_node(quest_ui_path).process_mode = Node.PROCESS_MODE_INHERIT
	confirm_ui.visible = false
	ampong.can_move = true

# ===============================
# TRANSITION2
# ===============================
func _transition2():
	ampong.position = ampong_spawn2
	amin.position = amin_spawn2
	an.position = an_spawn2

	ampong.can_move = false
	amin.stop_follow()

	ampong.get_node("AnimatedSprite2D").play("Idle_Up")
	amin.get_node("AnimatedSprite2D").play("Idle_Down")
	an.get_node("AnimatedSprite2D").play("Idle_Up")
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout
	start_dialog_lampion()

# ===============================
# DIALOG LAMPION
# ===============================
func start_dialog_lampion():
	phase = Phase.CUTSCENE
	here.visible = false
	here2.visible = false
	here3.visible = false
	here4.visible = false
	here5.visible = false
	here6.visible = false
	here7.visible = false

	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Kami juga ada upacara adat yang bernama Bakar Wangkang"},
		{"name": "Ampong", "emotion": 2, "text": "Bakar? Wow pakai api dong!"},
		{"name": "Amin", "emotion": 2, "text": "Ya iya, kalau pakai air namanya bukan bakar, namanya rendam.. Jadi bakar wangkang itu bakar apa An?"},
		{"name": "An", "emotion": 1, "text": "Bakar Wangkang itu adalah tradisi membakar replika kapal Wangkang sebagai bentuk penghormatan dan doa supaya arwah-arwah terlantar dapat kembali ke alam baka.",
		"popup": preload("res://Bakar wangkang.jpeg")},
		{"name": "Ampong", "emotion": 3, "text": "Ihh, seram!"},
		{"name": "An", "emotion": 1, "text": "Tradisi ini jadi simbol pengantar arwah. Tapi..."},
		{"name": "An", "emotion": 2, "text": "Ada yang lebih seram lagi loh! Namanya tatung"},
		{"name": "An", "emotion": 0, "text": "Jadi nanti akan ada pawai para tatung yang menjadi medium roh",
		"popup": preload("res://Tatung2.jpg")},
		{"name": "An", "emotion": 0, "text": "Mereka akan kerasukan roh dewa atau leluhur dan akan menusukkan benda tajam ke tubuh!",
		"popup": preload("res://Tatung3.jpg")},
		{"name": "Ampong", "emotion": 3, "text": "Amin!! Seram!"},
		{"name": "Amin", "emotion": 3, "text": "Udahlah Ampong, namanya juga tradisi"},
		{"name": "An", "emotion": 2, "text": "Tapi mereka tidak akan terluka, dan pawai ini dilakukan untuk mengusir roh jahat serta memohon perlindungan dewa",
		"popup": preload("res://Tatung4.jpg")},
		{"name": "An", "emotion": 1, "text": "Yaudah kita bahas yang lain aja.."},
		{"name": "An", "emotion": 1, "text": "Lampion merah melambangkan keberuntungan dan kebahagiaan. Kami menuliskan harapan di kertas dan..."},
		{"name": "An", "emotion": 1, "text": "......"},
		{"name": "Amin", "emotion": 3, "text": "An? Kamu kenapa?"},
		{"name": "An", "emotion": 3, "text": "Maaf... aku... aku hanya..."},
		{"name": "An", "emotion": 3, "text": "Untuk pertama kalinya..."},
		{"name": "An", "emotion": 1, "text": "Aku bisa berbagi budayaku..."},
		{"name": "An", "emotion": 1, "text": "Dan kalian... mendengarkan... kalian tidak... menolakku..."},
		{"name": "Ampong", "emotion": 3, "text": "....."},
		{"name": "Amin", "emotion": 3, "text": "An, dengar. Budayamu... indah. KAMU indah."},
		{"name": "Ampong", "emotion": 3, "text": "Kami bersyukur... kamu mau berbagi dengan kami."},
		{"name": "Ampong", "emotion": 1, "text": "Dan aku mau buat lampion!"},
		{"name": "Amin", "emotion": 3, "text": "Ampong! Tidak sopan!"},
		{"name": "An", "emotion": 1, "text": "Tidak apa-apa, lebih baik kita tulis harapan kita untuk tahun ini yuk!"},
	])
	dialogue_ui.dialogue_finished.connect(_on_lampion_finished, CONNECT_ONE_SHOT)

func _on_lampion_finished():
	await get_tree().create_timer(0.5).timeout
	start_minigame_writing()  # ← langsung ke minigame, bukan transition dulu

func start_minigame_writing():
	# Instantiate minigame di atas scene
	var writing = writing_scene.instantiate()
	get_tree().current_scene.add_child(writing)
	writing.process_mode = Node.PROCESS_MODE_ALWAYS

	# Pause scene utama tapi minigame tetap jalan
	get_tree().paused = true

	# Connect signal done
	writing.connect("done", _on_writing_done, CONNECT_ONE_SHOT)

func _on_writing_done(text: String):
	get_tree().paused = false
	
	# Simpan teks kalau perlu
	print("Harapan ditulis: ", text)

	start_dialog_ending()

	# ===============================
	# ENDING
	# ===============================
func start_dialog_ending():
	dialogue_ui.start_dialogue([
		{"name": "Kertas Ampong", "text": "[i]Semoga kita bertiga teman selamanya![/i]"},
		{"name": "Kertas Amin", "text": "[i]Semoga An tidak pernah merasa sendirian lagi.[/i]"},
		{"name": "Kertas An", "text": "[i]Terima kasih Tuhan akhirnya aku punya rumah. Akhirnya aku punya keluarga. Semoga ini berlangsung selamanya.[/i]"},
		{"name": "An", "emotion": 3, "text": "..."},
		{"name": "An", "emotion": 3, "text": "Selama ini... aku merasa seperti benang kusut... tidak tahu tempatku di mana..."},
		{"name": "An", "emotion": 3, "text": "Tapi kalian... kalian menunjukkan padaku..."},
		{"name": "An", "emotion": 1, "text": "Bahwa setiap benang... punya tempatnya dalam tenunan."},
		{"name": "Ampong", "emotion": 1, "text": "Seperti kata Nenek... berbeda tapi bersama..."},
		{"name": "Amin", "emotion": 1, "text": "Menjadi indah."},
	])
	dialogue_ui.dialogue_finished.connect(_on_ending_finished, CONNECT_ONE_SHOT)

func _on_ending_finished():
	await get_tree().create_timer(0.5).timeout
	start_dialog_ending2()

# ===============================
# ENDING
# ===============================
func start_dialog_ending2():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 1, "text": "Ampong, Amin... aku ingin bilang sesuatu..."},
		{"name": "Ampong dan Amin", "text": "Apa, An?"},
	])
	dialogue_ui.dialogue_finished.connect(_on_ending2_finished, CONNECT_ONE_SHOT)
	start_ending()
# ===============================
# ENDING
# ===============================
func start_ending():
	illustration.modulate.a = 0.0
	illustration.visible = true
	var tween = create_tween()
	tween.tween_property(illustration, "modulate:a", 1.0, 1.0)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	start_dialog_ending3()

# ===============================
# ENDING
# ===============================
func start_dialog_ending3():
	dialogue_ui.start_dialogue([
		{"name": "An", "emotion": 3, "text": "Terima kasih... sudah mengajariku... bahwa berbeda itu bukan salah."},
		{"name": "An", "emotion": 3, "text": "Terima kasih... sudah menjadi keluargaku."},
		{"name": "An", "emotion": 1, "text": "Kalian... menyelamatkan hidupku."},
		{"name": "Ampong", "emotion": 3, "text": "An..."},
		{"name": "Ampong", "emotion": 3, "text": "Kamu juga menyelamatkan kami... kamu mengajarkan kami... arti persahabatan yang sesungguhnya..."},
		{"name": "Amin", "emotion": 3, "text": "Kita... saling menyelamatkan..."},
		{"name": "An", "emotion": 3, "text": "..."},
		{"name": "An", "emotion": 1, "text": "Aku... sudah menemukan rumah..."},
		{"name": "Ampong", "emotion": 0, "text": "Iya, An. Rumahmu ada di sini."},
		{"name": "Amin", "emotion": 1, "text": "Di hati kami. Selamanya."},
	])
	dialogue_ui.dialogue_finished.connect(_on_ending2_finished, CONNECT_ONE_SHOT)

func _on_ending2_finished():
	await get_tree().create_timer(0.5).timeout
	_final()

# ===============================
# FINAL
# ===============================
func _final():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 1.5)
	await tween.finished
	get_tree().change_scene_to_file("res://credits2.tscn")
