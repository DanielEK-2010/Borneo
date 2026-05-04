extends Control

@onready var credits_label: RichTextLabel = $"Node2D/Credits label"
@onready var NITT:= $BACK2MENU
@onready var buttons := $EXIT

@export var scroll_speed: float = 100.0

func _ready() -> void:
	buttons.visible = false
	NITT.visible = false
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
		Ayhner Blessamaeri Gaho
		Cherise Fedora
		Daniel Ethan Khouwindra
		Felice Calista Angelina
		
		WRITTEN BY:
		Ayhner Blessamaeri Gaho
		
		LEAD PROGRAMMER:
		Daniel Ethan Khouwindra
		
		GAME PROGRAMMER:
		Cherise Fedora
		
		ART BY:
		Cherise Fedora
		Felice Calista Angelina
		
		MUSIC BY:
		Ayhner Blessamaeri Gaho
		
		SPECIAL THANKS TO:
		Paulus Andeka
		
​	Damai dimulai dari kesediaan
			 untuk saling menghargai."

func _process(delta: float) -> void:
	credits_label.position.y -= scroll_speed * delta
	
	if credits_label.position.y + (credits_label.size.y * credits_label.scale.y) + 200 < 0:
		buttons.visible = true
		NITT.visible = true
	
func _on_back_2menu_pressed() -> void:
	get_tree().change_scene_to_file("res://MainMenu.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()
