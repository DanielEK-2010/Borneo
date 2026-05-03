extends Control

@onready var bg := $illus_bg
@onready var credits_label: RichTextLabel = $"Node2D/Credits label"
@onready var NITT: Button = $BACK2MENU
@onready var buttons := $BACK2MENU

@export var scroll_speed: float = 50.0

var dragging := false
var drag_offset := Vector2.ZERO  # no brackets needed around this

func _ready() -> void:
	
	buttons.visible = false  # hide until credits finish
	credits_label.scale = Vector2(2.5, 2.5)
	credits_label.position.y = get_viewport_rect().size.y
	@warning_ignore("integer_division")
	credits_label.position.x = get_window().size.x / 5

	$"Node2D/Credits label".bbcode_enabled = true

	var font := FontFile.new()
	font.font_data = load("res://GrapeSoda.ttf")
	credits_label.add_theme_font_override("normal_font", font)

	credits_label.text = "
	A LITTLE WHISPER IN BORNEO
		DEVELOPED BY:
		Ayhner smth
		Cherise smth
		Ethan smth
		Mele
	"

func _process(delta: float) -> void:
	credits_label.position.y -= scroll_speed * delta

	# Keep credits centered horizontally
	credits_label.position.x = (get_viewport_rect().size.x \
		- credits_label.size.x * credits_label.scale.x) / 2

	# Show buttons when credits have fully scrolled past
	if credits_label.position.y + credits_label.size.y * credits_label.scale.y < 0:
		buttons.visible = true

	# Move bg with mouse while dragging
	if dragging:
		bg.global_position = get_global_mouse_position() + drag_offset

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var local_pos = bg.to_local(get_global_mouse_position())
		if event.pressed and bg.get_rect().has_point(local_pos):
			dragging = true
			drag_offset = bg.global_position - event.position  # ← inside if, before else
		else:
			dragging = false

func _on_ExitButton_pressed() -> void:
	get_tree().quit()

func _on_BackButton_pressed() -> void:
	get_tree().change_scene_to_file("res://path_to_start_menu.tscn")
