extends Control

@export var hitam_path : NodePath

@onready var credits_label: RichTextLabel = $"Node2D/Credits label"
@onready var NITT:= $BACK2MENU
@onready var buttons := $EXIT
@onready var end_img: = $end
var ended := false  # add this at the top with your other vars

@onready var hitam = get_node(hitam_path)

@export var scroll_speed: float = 75.0

func _ready() -> void:
	hitam.visible = true
	hitam.modulate.a = 1.0
	
	buttons.visible = false
	NITT.visible = false
	end_img.visible = false
	credits_label.scale = Vector2(2.5, 2.5)
	credits_label.position.y = get_viewport_rect().size.y
	@warning_ignore("integer_division")
	credits_label.position.x = get_window().size.x / 5

	$"Node2D/Credits label".bbcode_enabled = true

	var font := FontFile.new()
	font.font_data = load("res://GrapeSoda.ttf")
	credits_label.add_theme_font_override("normal_font", font)

	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 0.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	hitam.visible = false
	await get_tree().create_timer(0.3).timeout

	credits_label.text = "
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
		if not ended:
			ended = true
			fade_in_endings()

func fade_in_endings() -> void:
	# set all invisible and transparent first
	buttons.modulate.a = 0.0
	NITT.modulate.a = 0.0
	end_img.modulate.a = 0.0
	buttons.visible = true
	NITT.visible = true
	end_img.visible = true
	
	# tween them all to full opacity
	var tween = create_tween()
	tween.set_parallel(true)  # fade all at the same time
	tween.tween_property(buttons, "modulate:a", 1.0, 2.0)
	tween.tween_property(NITT, "modulate:a", 1.0, 2.0)
	tween.tween_property(end_img, "modulate:a", 1.0, 2.0)
	
func _on_back_2menu_pressed() -> void:
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	get_tree().change_scene_to_file("res://MainMenu.tscn")

func _on_exit_pressed() -> void:
	hitam.modulate.a = 0.0
	hitam.visible = true
	var tween = create_tween()
	tween.tween_property(hitam, "modulate:a", 1.0, 2.0)\
		 .set_trans(Tween.TRANS_SINE)
	await tween.finished
	get_tree().quit()
