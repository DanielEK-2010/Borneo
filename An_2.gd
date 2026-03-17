extends CharacterBody2D

@export var run_speed = 160
@export var run_direction = Vector2(1, 0)  # arah kabur, sesuaikan di editor

@onready var sprite = $AnimatedSprite2D

var player_in_range = false
var has_been_interacted = false
var is_running = false

func _physics_process(_delta):
	if is_running:
		velocity = run_direction.normalized() * run_speed
		move_and_slide()
		_play_run_anim()

func _input(event):
	if not player_in_range:
		return
	if has_been_interacted:
		return
	if event.is_action_pressed("Interact"):
		has_been_interacted = true
		get_node("/root/Scene2/Cutscene_manager").on_an_interacted()

func run_away():
	is_running = true
	await get_tree().create_timer(2.5).timeout
	queue_free()

func _play_run_anim():
	if run_direction.x > 0:
		sprite.flip_h = false
		sprite.play("Walk_Right")
	elif run_direction.x < 0:
		sprite.flip_h = true
		sprite.play("Walk_Right")
	elif run_direction.y < 0:
		sprite.play("Walk_Up")
	else:
		sprite.play("Walk_Down")

func _on_interact_area_body_entered(body):
	if body.name == "Ampong":
		player_in_range = true

func _on_interact_area_body_exited(body):
	if body.name == "Ampong":
		player_in_range = false
