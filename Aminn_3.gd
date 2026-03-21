extends CharacterBody2D

@export var player_path : NodePath
@export var speed = 70
@export var stop_distance = 60

@onready var player = get_node(player_path)
@onready var sprite = $AnimatedSprite2D

var follow_mode = false
var last_direction = "down"
var override_anim = false

func start_follow():
	follow_mode = true

func force_play(anim_name: String, flip: bool = false):
	override_anim = true
	sprite.flip_h = flip
	sprite.play(anim_name)

func stop_override():
	override_anim = false

func _physics_process(_delta):
	if override_anim:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	if player == null:
		return
	if not follow_mode:
		velocity = velocity.lerp(Vector2.ZERO, 0.2)
		move_and_slide()
		sprite.play("Idle_Down")
		return

	var dist = global_position.distance_to(player.global_position)
	if dist < stop_distance:
		velocity = velocity.lerp(Vector2.ZERO, 0.1)
		move_and_slide()
		play_idle()
		return

	var direction = (player.global_position - global_position).normalized()
	velocity = velocity.lerp(direction * speed, 0.1)
	move_and_slide()
	update_direction(direction)
	play_walk()

func update_direction(direction):
	if abs(direction.x) > abs(direction.y):
		last_direction = "right" if direction.x > 0 else "left"
	else:
		last_direction = "down" if direction.y > 0 else "up"

func play_walk():
	if last_direction == "left":
		sprite.flip_h = true
		sprite.play("Walk_Right")
	else:
		sprite.flip_h = false
		sprite.play("Walk_" + last_direction.capitalize())

func play_idle():
	if last_direction == "left":
		sprite.flip_h = true
		sprite.play("Idle_Right")
	else:
		sprite.flip_h = false
		sprite.play("Idle_" + last_direction.capitalize())
