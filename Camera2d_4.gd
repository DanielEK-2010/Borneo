extends Camera2D

@export var ampong_path : NodePath
@export var pan_speed = 2.0
@export var return_speed = 3.0

@onready var ampong = get_node_or_null(ampong_path)

enum CamState { FOLLOW, CUTSCENE_PAN, CUTSCENE_HOLD, RETURNING }
var state = CamState.FOLLOW
var pan_target : Vector2 = Vector2.ZERO

func _process(delta):
	match state:
		CamState.FOLLOW:
			if get_parent() == ampong:
				# Jika menempel pada Ampong, cukup lerp ke posisi lokal (0,0)
				position = position.lerp(Vector2.ZERO, 8 * delta)
			elif ampong:
				global_position = global_position.lerp(ampong.global_position, 8 * delta)

		CamState.CUTSCENE_PAN:
			global_position = global_position.lerp(pan_target, pan_speed * delta)
			if global_position.distance_to(pan_target) < 3.0:
				state = CamState.CUTSCENE_HOLD

		CamState.RETURNING:
			var target = Vector2.ZERO if get_parent() == ampong else ampong.global_position
			var current = position if get_parent() == ampong else global_position
			
			if get_parent() == ampong:
				position = position.lerp(Vector2.ZERO, return_speed * delta)
				if position.length() < 2.0:
					state = CamState.FOLLOW
			else:
				global_position = global_position.lerp(ampong.global_position, return_speed * delta)
				if global_position.distance_to(ampong.global_position) < 2.0:
					state = CamState.FOLLOW

func pan_to(target_pos: Vector2):
	pan_target = target_pos
	state = CamState.CUTSCENE_PAN

func return_to_player():
	state = CamState.RETURNING
