extends CharacterBody2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var waiting: Sprite2D = $Waiting
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var waiting_timer: Timer = $WaitingTimer

var quest_ui  

const SPEED = 100.0
var rng = RandomNumberGenerator.new()
var startFishing = false
var waitForFish = false
var fishBitten = false
var maxWaitingTime = 4
var last_direction = "down"
var in_fishing_zone = false

var fish_count = 0
var fish_target = 3

func _ready() -> void:
	waiting.visible = false
	
	# 🔥 FIX UTAMA (ambil dari root scene, bukan parent)
	quest_ui = get_tree().current_scene.get_node("QuestUI")
	
	# 🛡️ Safety check
	if quest_ui == null:
		print("❌ QuestUI NOT FOUND")
		return
	
	# ⏳ Tunggu 1 frame biar UI ready
	await get_tree().process_frame
	
	quest_ui.show_quest("Tangkap ikan! (0/" + str(fish_target) + ")")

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
	print("START FISHING")
	startFishing = true
	animated_sprite_2d.play("Fishing_start")

func _stop_fishing():
	fishBitten = false
	waitForFish = false
	animation_player.stop()
	animated_sprite_2d.visible = true
	waiting.visible = false
	startFishing = false

func _wait_for_fish():
	animated_sprite_2d.visible = false
	waiting.visible = true
	if waiting_timer.time_left == 0:
		waiting_timer.wait_time = rng.randf_range(1, maxWaitingTime)
		waiting_timer.start()

func _fish_bitten_animation():
	var forceX = rng.randf_range(-1, 1) * 2
	var forceY = rng.randf_range(-1, 1) * 2
	waiting.offset = Vector2(forceX, forceY)

func _on_animated_sprite_2d_animation_finished():
	if animated_sprite_2d.animation == "Fishing_start":
		waitForFish = true
	elif animated_sprite_2d.animation == "Fishing_end":
		startFishing = false
		_start_mini_game()

func _on_waiting_timer_timeout() -> void:
	waiting_timer.stop()
	animation_player.stop()
	fishBitten = false
	waitForFish = false
	animated_sprite_2d.visible = true
	waiting.visible = false
	animated_sprite_2d.play("Fishing_end")

func _start_mini_game():
	get_tree().paused = true
	PhysicsServer2D.set_active(true)
	var fishingGame = load("res://Minigame_Mancing_2.tscn").instantiate()
	fishingGame.process_mode = Node.PROCESS_MODE_ALWAYS
	fishingGame.connect("tree_exited", _on_minigame_finished)
	get_tree().current_scene.add_child(fishingGame)

func _on_minigame_finished():
	_stop_fishing()

	fish_count += 1
	
	if quest_ui != null:
		quest_ui.show_quest("Tangkap ikan! (" + str(fish_count) + "/" + str(fish_target) + ")")

	if fish_count >= fish_target:
		await get_tree().create_timer(1.0).timeout
		
		if quest_ui != null:
			quest_ui.hide_quest()
			
		Global.from_minigame = true
		get_tree().change_scene_to_file("res://Scene5.tscn")

# ─── MOVEMENT ──────────────────────────────────────
func _move_state():
	if Input.is_action_just_pressed("Interact"):
		if in_fishing_zone and last_direction == "up":
			_start_fishing()
		return
	var direction = Input.get_vector("Walk_Left", "Walk_Right", "Walk_Up", "Walk_Down")
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		_update_direction(direction)
	else:
		velocity = velocity.lerp(Vector2.ZERO, 0.2)
	if not startFishing:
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
