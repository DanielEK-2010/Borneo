extends Area2D

# 1. Tracking state
var is_dragging = false
var inside_bowl_zone = false

func _ready():
	# Connect signals to know when we are over the bowl
	# You can do this in the editor 'Node' tab too!
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _input_event(_viewport, event, _shape_idx):
	# 2. Detect the initial "Grab"
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_dragging = event.pressed

func _process(_delta):
	# 3. If dragging, make the ingredient follow the mouse
	if is_dragging:
		global_position = get_global_mouse_position()
	
	# 4. If we let go while over the bowl... SUCCESS!
	if not is_dragging and inside_bowl_zone:
		add_to_bowl()

func _on_area_entered(area):
	if area.name == "BowlArea":
		inside_bowl_zone = true

func _on_area_exited(area):
	if area.name == "BowlArea":
		inside_bowl_zone = false

func add_to_bowl():
	print("Ingredient added!")
	# Hide the ingredient or play a "splash" animation
	queue_free() # Removes the ingredient from the game
# Called when the node enters the scene tree for the first time.
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

	pass


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.
