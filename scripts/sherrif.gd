extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -250.0
const GHOST_SCENE = preload("res://scenes/ghost.tscn") # Path to your ghost scene

var movement_data: Array = [] # Stores movement data
var recording: bool = true # Flag to toggle recording

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Record movement data if recording is enabled
	if recording:
		movement_data.append({"position": position, "velocity": velocity})

	# Spawn ghost on button press
	if Input.is_action_just_pressed("loop"): # Replace with your desired action
		spawn_ghost()
		global_position = get_parent().get_node("RespawnPoint").global_position

func spawn_ghost() -> void:
	if movement_data.size() > 0:
		var ghost = GHOST_SCENE.instantiate()
		get_parent().add_child(ghost)
		ghost.start_replay(movement_data)
		movement_data.clear() # Clear data after spawning ghost
