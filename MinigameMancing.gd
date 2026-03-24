extends Node2D

signal minigame_finished(success: bool, fish_count: int)

# Tombol yang valid
const VALID_KEYS = [
	"Walk_Up", "Walk_Down", "Walk_Left", "Walk_Right"
]

const KEY_LABELS = {
	"Walk_Up": "▲",
	"Walk_Down": "▼",
	"Walk_Left": "◄",
	"Walk_Right": "►"
}

@export var keys_per_round: int = 7
@export var fish_needed_min: int = 3
@export var fish_needed_max: int = 5
@export var base_time_per_key: float = 2.0
@export var time_reduction: float = 0.15  # makin cepat tiap tombol

@onready var key_display = $UI/KeyDisplay
@onready var status_label = $UI/StatusLabel
@onready var fish_label = $UI/FishLabel
@onready var timer = $Timer
@onready var background = $UI/Background

var current_keys = []
var current_index = 0
var miss_count = 0
var fish_caught = 0
var fish_needed = 0
var current_time_limit = 0.0
var waiting_for_cast = true
var game_active = false

# ===============================
# READY
# ===============================
func _ready():
	fish_needed = randi_range(fish_needed_min, fish_needed_max)
	fish_label.text = "Ikan: 0/" + str(fish_needed)
	status_label.text = "Tekan SPASI untuk lempar kail!"
	_clear_key_display()
	timer.one_shot = true

func _input(event):
	if waiting_for_cast:
		if event.is_action_pressed("ui_accept"):
			_start_round()
		return

	if not game_active:
		return

	# Cek tombol yang ditekan
	for key in VALID_KEYS:
		if event.is_action_pressed(key):
			_on_key_pressed(key)
			break

# ===============================
# LEMPAR KAIL
# ===============================
func _start_round():
	waiting_for_cast = false
	game_active = false
	miss_count = 0
	current_index = 0

	status_label.text = "Ikan tertarik...!"
	_clear_key_display()

	# Tunggu sebentar sebelum tombol muncul
	await get_tree().create_timer(randf_range(1.0, 2.5)).timeout

	status_label.text = "TEKAN SEKARANG!"
	_generate_keys()
	_show_next_key()

# ===============================
# GENERATE DERETAN TOMBOL
# ===============================
func _generate_keys():
	current_keys.clear()
	for i in range(keys_per_round):
		current_keys.append(VALID_KEYS[randi() % VALID_KEYS.size()])

	# Tampilkan semua tombol sekaligus
	_clear_key_display()
	for i in range(current_keys.size()):
		var label = Label.new()
		label.text = KEY_LABELS[current_keys[i]]
		label.add_theme_font_size_override("font_size", 36)
		label.modulate = Color(0.4, 0.4, 0.4, 1)  # abu-abu dulu
		label.name = "Key_" + str(i)
		key_display.add_child(label)

	# Highlight tombol pertama
	_highlight_current()

func _highlight_current():
	if current_index >= current_keys.size():
		return
	var label = key_display.get_node("Key_" + str(current_index))
	label.modulate = Color(1, 1, 0, 1)  # kuning = aktif

	# Set timer — makin cepat tiap tombol
	current_time_limit = max(0.4, base_time_per_key - (current_index * time_reduction))
	timer.wait_time = current_time_limit
	timer.start()
	game_active = true

# ===============================
# CEK TOMBOL
# ===============================
func _on_key_pressed(key: String):
	if not game_active:
		return
	if current_index >= current_keys.size():
		return

	timer.stop()

	if key == current_keys[current_index]:
		# Benar!
		var label = key_display.get_node("Key_" + str(current_index))
		label.modulate = Color(0, 1, 0, 1)  # hijau = benar
		current_index += 1

		if current_index >= current_keys.size():
			# Semua tombol benar — dapat ikan!
			_on_fish_caught()
		else:
			_highlight_current()
	else:
		# Salah!
		_on_miss()

# ===============================
# MISS
# ===============================
func _on_miss():
	game_active = false
	miss_count += 1

	var label = key_display.get_node("Key_" + str(current_index))
	label.modulate = Color(1, 0, 0, 1)  # merah = salah

	if miss_count >= 3:
		# Gagal total
		status_label.text = "Ikan kabur! Coba lagi..."
		await get_tree().create_timer(1.5).timeout
		_reset_round()
	else:
		# Ikan hampir lepas
		status_label.text = "Hampir! Ikan hampir lepas! (" + str(3 - miss_count) + " kesempatan lagi)"
		await get_tree().create_timer(1.0).timeout
		# Reset ke tombol yang salah
		current_index = max(0, current_index - 1)
		_highlight_current()

# ===============================
# TIMEOUT — terlalu lambat
# ===============================
func _on_timer_timeout():
	_on_miss()

# ===============================
# DAPAT IKAN
# ===============================
func _on_fish_caught():
	game_active = false
	fish_caught += 1
	fish_label.text = "Ikan: " + str(fish_caught) + "/" + str(fish_needed)
	status_label.text = "YEAY! Dapat ikan! 🎣"

	await get_tree().create_timer(1.5).timeout

	if fish_caught >= fish_needed:
		# Selesai!
		status_label.text = "Selesai mancing!"
		await get_tree().create_timer(1.0).timeout
		emit_signal("minigame_finished", true, fish_caught)
	else:
		_reset_round()

# ===============================
# RESET ROUND
# ===============================
func _reset_round():
	waiting_for_cast = true
	game_active = false
	current_index = 0
	miss_count = 0
	_clear_key_display()
	status_label.text = "Tekan SPASI untuk lempar kail lagi!"

func _clear_key_display():
	for child in key_display.get_children():
		child.queue_free()
