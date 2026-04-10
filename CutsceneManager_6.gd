extends Node

@export var ampong_path : NodePath
@export var amin_path : NodePath
@export var an_path : NodePath
@export var camera_path : NodePath
@export var dialogue_ui_path : NodePath
@export var narration_ui_path : NodePath
@export var quest_ui_path : NodePath
@export var hitam_path : NodePath

@onready var ampong = get_node(ampong_path)
@onready var amin = get_node(amin_path)
@onready var an = get_node(an_path)
@onready var cam = get_node(camera_path)
@onready var dialogue_ui = get_node(dialogue_ui_path)
@onready var narration_ui = get_node(narration_ui_path)
@onready var quest_ui = get_node(quest_ui_path)
@onready var hitam = get_node(hitam_path)

# ===============================
# READY
# ===============================
func _ready():
	hitam.visible = true
	hitam.modulate.a = 1.0

	await get_tree().process_frame
	cam.reparent(ampong)
	cam.position = Vector2.ZERO

	await get_tree().create_timer(0.3).timeout
	start_opening()

# ===============================
# OPENING — fade in + narasi time skip
# ===============================
func start_opening():
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false

	await get_tree().create_timer(0.3).timeout

	narration_ui.start_narration([
		"Sejak saat itu, mereka sering bermain bersama...",
		"Hari demi hari berlalu, persahabatan mereka semakin erat."
	])
	narration_ui.narration_finished.connect(_on_narration_finished, CONNECT_ONE_SHOT)

func _on_narration_finished():
	await get_tree().create_timer(0.3).timeout
	start_dialog_main()

# ===============================
# DIALOG UTAMA
# ===============================
func start_dialog_main():
	dialogue_ui.start_dialogue([
		{"name": "Amin",   "text": "Ampong, kamu telat lagi! Sudah berapa kali kami tungguin kamu?"},
		{"name": "Ampong", "text": "Ahaha… Maaf teman-teman, yuk main!"},
		{"name": "Amin",   "text": "An, ingat tidak saat kita pertama kali bertemu di jembatan itu? Kenapa kamu termenung melihat sungai?"},
		{"name": "An",     "text": "… Pada saat itu, aku selalu dibully karena aku berbeda…"},
		{"name": "Ampong", "text": "Berbeda dari mana? Kamu kan manusia. Atau kamu alien yah???"},
		{"name": "Amin",   "text": "Ampong!"},
		{"name": "Ampong", "text": "Aku hanya bercanda… haha… tidak lucu ya…"},
		{"name": "Amin",   "text": "Kenapa mereka membully kamu An?"},
		{"name": "An",     "text": "Karena aku berbeda… aku Tionghoa... Di setiap tempat kami pindah... anak-anak selalu... menjauhi aku. Mereka bilang aku... tidak boleh main dengan mereka... karena aku... berbeda..."},
		{"name": "An",     "text": "Aku... sudah lelah... Setiap kali aku mulai suka dengan tempat baru... kami pindah lagi. Setiap kali aku berusaha berteman... mereka menolakku. Aku hanya ingin... punya teman... Hanya ingin punya... tempat yang bisa aku sebut rumah..."},
		{"name": "Amin",   "text": "An... dengarkan aku baik-baik."},
		{"name": "Amin",   "text": "Aku Melayu. Ampong Dayak. Kamu Tionghoa. Dan tahu nggak? Itu... adalah hal yang paling keren yang pernah aku dengar!"},
		{"name": "An",     "text": "...Keren...?"},
		{"name": "Ampong", "text": "Iya! Bayangkan... kita semua punya cerita berbeda. Budaya berbeda. Makanan berbeda. An, itu bukan kelemahan... itu adalah kekuatan!"},
		{"name": "Amin",   "text": "An... kamu nggak aneh. Kamu nggak berbeda dalam arti buruk. Kamu ISTIMEWA. Dan kami... kami akan jadi temanmu."},
		{"name": "An",     "text": "Kalian... benar-benar mau... berteman... denganku? Walaupun... aku... berbeda?"},
		{"name": "Amin",   "text": "KARENA kamu berbeda, An. Bukan walaupun."},
		{"name": "Ampong", "text": "Mulai sekarang, kamu nggak bakal sendirian lagi."},
		{"name": "Amin",   "text": "Teman... selamanya."},
		{"name": "An",     "text": "Te... terima kasih... Kalian... tidak tahu... betapa... aku sudah menunggu kata-kata ini... seumur hidupku..."},
		{"name": "Ampong", "text": "An! Besok, kami mau ajak kamu jalan-jalan! Mau nggak?"},
		{"name": "An",     "text": "Ke... kemana?"},
		{"name": "Amin",   "text": "Kami mau tunjukin budaya kami ke kamu! Ke rumah panjang Dayak, terus ke rumah Melayu!"},
		{"name": "Ampong", "text": "Kamu pasti suka! Banyak yang seru!"},
		{"name": "An",     "text": "...Aku... aku mau..."},
	])
	dialogue_ui.dialogue_finished.connect(_on_main_finished, CONNECT_ONE_SHOT)

func _on_main_finished():
	_fade_to_scene7()

# ===============================
# FADE OUT KE SCENE 7
# ===============================
func _fade_to_scene7():
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	get_tree().change_scene_to_file("res://Scene 6 Part 2.tscn")
