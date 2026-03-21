extends CharacterBody2D

@export var run_speed = 160
@export var run_direction = Vector2(1, 0)

@onready var sprite = $AnimatedSprite2D

var player_in_range = false
var has_been_interacted = false
var is_running = false

func _physics_process(_delta):
	if is_running:
		velocity = run_direction.normalized() * run_speed
		move_and_slide()

func _input(event):
	if not player_in_range:
		return
	if has_been_interacted:
		return
	if event.is_action_pressed("Interact"):
		has_been_interacted = true
		get_node("/root/Scene4/CutsceneManager_4").on_an_interacted()

func _on_interact_area_body_entered(body):
	if body.name == "Ampong":
		player_in_range = true

func _on_interact_area_body_exited(body):
	if body.name == "Ampong":
		player_in_range = false
