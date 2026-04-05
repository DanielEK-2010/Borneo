extends Control

@onready var catch_bar: ProgressBar = $PanelContainer/MarginContainer/VBoxContainer/CatchBar

var onCatch := false
var catchSpeed := 25.0
var decaySpeed := 15.0
var catchingValue := 20.0
var fish_node = null
var target_node = null

func _ready() -> void:
	catch_bar.value = catchingValue
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	
	var root = get_parent()  # MinigameMancing
	
	# Set semua node process always
	for child in root.get_children():
		child.process_mode = Node.PROCESS_MODE_ALWAYS
		for subchild in child.get_children():
			subchild.process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Simpan referensi Fish dan Target
	fish_node = root.find_child("Fish")
	target_node = root.find_child("Target")
	
	# Tampilkan Fish dan Target saat minigame mulai
	if fish_node: fish_node.visible = true
	if target_node: target_node.visible = true

func _physics_process(_delta: float) -> void:
	if onCatch:
		catchingValue += catchSpeed * _delta
	else:
		catchingValue -= decaySpeed * _delta

	catchingValue = clamp(catchingValue, 0.0, 100.0)
	catch_bar.value = catchingValue

	if catchingValue >= 100.0:
		_game_end(true)
	elif catchingValue <= 0.0:
		_game_end(false)

func _game_end(_success: bool) -> void:
	set_physics_process(false)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	# Sembunyikan seluruh minigame sekaligus
	get_parent().visible = false
	
	await get_tree().create_timer(0.1).timeout
	get_tree().paused = false
	get_parent().queue_free()

func _on_target_target_entered() -> void:
	onCatch = true

func _on_target_target_exited() -> void:
	onCatch = false
