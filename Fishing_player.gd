extends CharacterBody2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var tile_marker = $AnimatedSprite2D/tilemarker
@onready var waiting: Sprite2D = $Waiting
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var waiting_timer: Timer = $WaitingTimer

const SPEED = 100.0
var rng = RandomNumberGenerator.new()
var startFishing = false
var waitForFish = false
var fishBitten = false
var maxWaitingTime = 4
var last_direction = "down"

func _ready() -> void:
	waiting.visible = false

func _physics_process(_delta):
	if startFishing:
		_fishing_state()
	else:
		_move_state()
	move_and_slide()

# ─── FISHING ───────────────────────────────────────
func _fishing_state():
	velocity = Vector2.ZERO
	if waitForFish: _wait_for_fish()
	if fishBitten: _fish_bitten_animation()

func _start_fishing():
	startFishing = true
	animated_sprite_2d.play("fishing_start")

func _stop_fishing():
	fishBitten = false
	waitForFish = false
	animation_player.stop()
	animated_sprite_2d.visible = true
	waiting.visible = false
	startFishing = false

func _wait_for_fish():
	animated_sprite_2d.visible = false
	animation_player.play("waiting")
	if waiting_timer.time_left == 0:
		waiting_timer.wait_time = rng.randf_range(1, maxWaitingTime)
		waiting_timer.start()

func _fish_bitten_animation():
	var forceX = rng.randf_range(-1, 1) * 2
	var forceY = rng.randf_range(-1, 1) * 2
	waiting.offset = Vector2(forceX, forceY)

func _get_tile_data():
	var tileMap = get_parent().find_child("TileMap")
	if not tileMap: return null
	var searchPosition = tileMap.local_to_map(tile_marker.global_position)
	var data = tileMap.get_cell_tile_data(0, searchPosition)
	if data: return data.get_custom_data("type")

func _on_animated_sprite_2d_animation_finished():
	if animated_sprite_2d.animation == "fishing_start":
		waitForFish = true
	elif animated_sprite_2d.animation == "fishing_end":
		startFishing = false

func _start_mini_game():
	get_tree().paused = true
	PhysicsServer2D.set_active(true)
	var fishingGame = load("res://Minigame_Mancing.tscn").instantiate()
	# Sambungkan sinyal selesai supaya bisa mancing lagi
	fishingGame.connect("tree_exited", _on_minigame_finished)
	get_tree().current_scene.add_child(fishingGame)

func _on_minigame_finished():
	# Reset semua, player bisa mancing lagi
	_stop_fishing()

func _on_waiting_timer_timeout() -> void:
	waiting_timer.stop()
	animation_player.stop()
	fishBitten = true
	waitForFish = false
	# Ikan kena! Langsung mulai minigame
	animated_sprite_2d.visible = true
	animated_sprite_2d.play("fishing_end")

# ─── MOVEMENT ──────────────────────────────────────
func _move_state():
	# Tekan interact hanya kalau di area air
	if Input.is_action_just_pressed("interact"):
		if _get_tile_data() == "water":
			_start_fishing()
		return

	var direction = Input.get_vector("Walk_Left", "Walk_Right", "Walk_Up", "Walk_Down")
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		_update_direction(direction)
	else:
		velocity = velocity.lerp(Vector2.ZERO, 0.2)

	_play_animation(direction)

func _update_direction(direction: Vector2):
	if abs(direction.x) > abs(direction.y):
		last_direction = "right" if direction.x > 0 else "left"
	else:
		last_direction = "down" if direction.y > 0 else "up"

func _play_animation(direction: Vector2):
	var state = "Walk" if direction != Vector2.ZERO else "Idle"
	if last_direction == "left":
		animated_sprite_2d.flip_h = true
		animated_sprite_2d.play(state + "_Right")
	else:
		animated_sprite_2d.flip_h = false
		animated_sprite_2d.play(state + "_" + last_direction.capitalize())
