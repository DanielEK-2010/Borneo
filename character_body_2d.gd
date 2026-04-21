extends CharacterBody2D

var jump_timer := 0.0
var jump_interval := 2.0 # jeda antar "set" lompatan

var jump_count := 0
var max_jumps_in_set := 2

var waiting_second_jump := false

func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# timer utama
	jump_timer += delta

	# mulai set lompatan
	if jump_timer >= jump_interval and jump_count == 0:
		do_jump()
		jump_count = 1
		waiting_second_jump = true
		jump_timer = 0.0

	# kalau udah lompat pertama, tunggu nyentuh tanah buat lompat kedua
	if waiting_second_jump and is_on_floor():
		do_jump()
		jump_count = 0
		waiting_second_jump = false

	move_and_slide()


func do_jump():
	velocity.y = -200.0
