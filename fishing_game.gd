extends Control

@onready var catch_bar: ProgressBar = $PanelContainer/MarginContainer/VBoxContainer/CatchBar

var onCatch := false
var catchSpeed := 25.0
var decaySpeed := 15.0
var catchingValue := 50.0

func _ready() -> void:
	catch_bar.value = catchingValue
	# Sembunyikan cursor OS, pakai cursor node aja
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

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
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)  # cursor balik
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(self, "global_position", global_position + Vector2(0, 700), 0.5)
	await tween.finished
	get_tree().paused = false
	queue_free()

func _on_target_target_entered() -> void:
	onCatch = true

func _on_target_target_exited() -> void:
	onCatch = false
