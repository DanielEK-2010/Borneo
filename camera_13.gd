extends Camera2D

signal returned_to_ampong  # ← add this

@export var ampong_path : NodePath
@export var pan_speed = 2.0
@export var return_speed = 3.0
@export var hold_duration = 2.0  # ← how long to stay at pan target

var ampong
var hold_timer = 0.0

enum CamState { FOLLOW, CUTSCENE_PAN, CUTSCENE_HOLD, RETURNING }
var state = CamState.FOLLOW
var pan_target : Vector2 = Vector2.ZERO

func _ready():
	ampong = get_node(ampong_path)

func _process(delta):
	if ampong == null:
		return
	match state:
		CamState.FOLLOW:
			global_position = global_position.lerp(ampong.global_position, 8 * delta)
		CamState.CUTSCENE_PAN:
			global_position = global_position.lerp(pan_target, pan_speed * delta)
			if global_position.distance_to(pan_target) < 3.0:
				state = CamState.CUTSCENE_HOLD
				hold_timer = hold_duration  # ← start countdown
		CamState.CUTSCENE_HOLD:
			hold_timer -= delta
			if hold_timer <= 0.0:
				state = CamState.RETURNING  # ← auto return after hold
		CamState.RETURNING:
			global_position = global_position.lerp(ampong.global_position, return_speed * delta)
			if global_position.distance_to(ampong.global_position) < 5.0:
				state = CamState.FOLLOW
				emit_signal("returned_to_ampong")  # ← notify cutscene manager
