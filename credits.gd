extends Control

@export var scroll_speed: float = 50.0 #pixels per second
@onready var credits_label: RichTextLabel = $"Node2D/Credits label"

func _ready() -> void:
	credits_label.scale = Vector2(2.5,2.5)
	credits_label.position.y = get_viewport_rect().size.y
	@warning_ignore("integer_division")
	credits_label.position.x =  (get_viewport_rect().size.x - credits_label.rect_size.x) / 2
	var font := DynamicFont.new()
	font.font_data = load("res://fonts/YourFontFile.ttf")
	font.size = 48  # set target text size in points
	its_label.add_font_override("normal_font", font)
	
	credits_label.text = "
	A LITTLE WHISPER IN BORNEO
	
			DEVELOPED BY:
			Ayhner smth
			cherise smth
			ethan smth
			melee
			" 

func _process(delta: float) -> void:
	credits_label.position.y -= scroll_speed * delta
	 

		
