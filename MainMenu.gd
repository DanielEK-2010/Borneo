extends Control

@onready var anim = $AnimationPlayer
@onready var hitam = $Hitam

func _on_start_pressed():
	start_sequence()

func start_sequence():
	hitam.move_to_front()
	anim.play("fade_out")
	await anim.animation_finished
	get_tree().change_scene_to_file("res://Scene1.tscn")
