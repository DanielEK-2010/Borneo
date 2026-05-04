extends Control

@onready var credits_label: RichTextLabel = $"Node2D/Credits label"
@onready var NITT:= $BACK2MENU
@onready var buttons := $EXIT

@export var scroll_speed: float = 50.0

func _ready() -> void:
	buttons.visible = false
	NITT.visible = false
	credits_label.scale = Vector2(2.5, 2.5)
	credits_label.position.y = get_viewport_rect().size.y
	@warning_ignore("integer_division")
	credits_label.position.x = get_viewport_rect().size.x / 5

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
		Meee
	"

func _process(delta: float) -> void:
	credits_label.position.y -= scroll_speed * delta

	credits_label.position.x = (get_viewport_rect().size.x - credits_label.size.x * credits_label.scale.x) / 2

	if credits_label.position.y + credits_label.size.y * credits_label.scale.y < 0:
		buttons.visible = true
		NITT.visble=true

func _on_buttons_pressed() -> void:
	get_tree().quit()

func _on_NITT_pressed() -> void:
	get_tree().change_scene_to_file("res://path_to_start_menu.tscn")
