extends Camera2D

@export var ampong_path : NodePath
@export var pan_speed = 2.0
@export var return_speed = 3.0

var ampong

enum CamState { FOLLOW, CUTSCENE_PAN, CUTSCENE_HOLD, RETURNING }
var state = CamState.FOLLOW
var pan_target : Vector2 = Vector2.ZERO

func _ready():
	ampong = get_node(ampong_path)

func _process(delta):
	if ampong ==null:
		return
	match state:
		CamState.FOLLOW:
			global_position = global_position.lerp(ampong.global_position, 8 * delta)

		CamState.CUTSCENE_PAN:
			global_position = global_position.lerp(pan_target, pan_speed * delta)
			if global_position.distance_to(pan_target) < 3.0:
				state = CamState.CUTSCENE_HOLD

		CamState.RETURNING:
			global_position = global_position.lerp(ampong.global_position, return_speed * delta)
			if global_position.distance_to(ampong.global_position) < 5.0:
				state = CamState.FOLLOW


func _on_interact_area_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
