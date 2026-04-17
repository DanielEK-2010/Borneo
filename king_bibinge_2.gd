extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction < 0:
		sprite.flip_h = true
		sprite.play("Idle_Left")
	elif direction > 0:
		sprite.flip_h = false
		sprite.play("Idle_Left")  # reuse same animation, just unflipped
