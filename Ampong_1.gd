extends CharacterBody2D

@export var speed = 80
@onready var sprite = $AnimatedSprite2D

var last_direction = "down"
var can_move = false

func _physics_process(_delta):
	if !can_move:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	var direction = Input.get_vector("Walk_Left", "Walk_Right", "Walk_Up", "Walk_Down")
	if direction != Vector2.ZERO:
		velocity = direction * speed
		update_animation_direction(direction)
	else:
		velocity = velocity.lerp(Vector2.ZERO, 0.2)
	move_and_slide()
	play_animation(direction)

func update_animation_direction(direction):
	if abs(direction.x) > abs(direction.y):
		last_direction = "right" if direction.x > 0 else "left"
	else:
		last_direction = "down" if direction.y > 0 else "up"

func play_animation(direction):
	var state = "Walk" if direction != Vector2.ZERO else "Idle"
	var anim_name = state + "_" + last_direction.capitalize()
	if last_direction == "left":
		sprite.flip_h = true
		sprite.play(state + "_Right")
	else:
		sprite.flip_h = false
		sprite.play(anim_name)


func _on_exit_to_scene_4_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
