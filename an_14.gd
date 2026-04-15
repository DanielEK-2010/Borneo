extends CharacterBody2D
@export var player_path : NodePath
@export var speed = 70
@export var stop_distance = 8
@export var offset_distance: float = 24.0
@onready var player = get_node(player_path)
@onready var sprite = $AnimatedSprite2D

var player_in_range = false
var has_been_interacted = false
var follow_mode = false
var last_direction = "up"

func start_follow():
	follow_mode = true

func get_follow_offset() -> Vector2:
	match player.last_direction:
		"up":    return Vector2(0, offset_distance)   # trail below
		"down":  return Vector2(0, -offset_distance)  # trail above
		"right": return Vector2(-offset_distance, 0)  # trail to the left
		"left":  return Vector2(offset_distance, 0)   # trail to the right
	return Vector2(0, offset_distance)

func _physics_process(_delta):
	if player == null:
		return
	if not follow_mode:
		velocity = velocity.lerp(Vector2.ZERO, 0.2)
		move_and_slide()
		return

	var target_pos = player.global_position + get_follow_offset()
	var dist = global_position.distance_to(target_pos)

	if dist < stop_distance:
		velocity = velocity.lerp(Vector2.ZERO, 0.1)
		move_and_slide()
		play_idle()
		return

	var direction = (target_pos - global_position).normalized()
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

func _on_interact_area_body_entered(body):
	if body.name == "Ampong":
		player_in_range = true

func _on_interact_area_body_exited(body):
	if body.name == "Ampong":
		player_in_range = false
