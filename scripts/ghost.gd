extends CharacterBody2D

var movement_data: Array = []
var replay_index: int = 0
var player = null  # Reference to player for tracking
var replay_finished = false

# Physics parameters for after replay
@export var gravity: float = 1800.0
@export var fall_gravity_multiplier: float = 1.5

@onready var animated_sprite = $AnimatedSprite2D

func _ready():
	# Ensure collision is set up correctly
	set_collision_layer(1)  # Same as player
	set_collision_mask(1)   # Same as player

func start_replay(data: Array) -> void:
	movement_data = data.duplicate()
	movement_data = compress_last_run_vector2(movement_data)
	replay_index = 0
	replay_finished = false
	
	# Set initial position
	if movement_data.size() > 0:
		global_position = movement_data[0]["position"]
		if "velocity" in movement_data[0]:
			velocity = movement_data[0]["velocity"]
	
	set_process(true)

func _process(_delta: float) -> void:
	if not replay_finished and replay_index < movement_data.size():
		# Get and apply current frame data
		var frame = movement_data[replay_index]
		global_position = frame["position"]
		if "velocity" in frame:
			velocity = frame["velocity"]
		animated_sprite.animation = frame["animation"]
		animated_sprite.flip_h = frame["flip_h"]
		
		replay_index += 1
	elif not replay_finished:
		# We've just finished replaying
		replay_finished = true
		# Optional: notify player the replay is done but ghost remains
		if player and player.has_method("ghost_replay_finished"):
			player.ghost_replay_finished(self)
		
		# Switch to physics process for real physics
		set_process(false)
		set_physics_process(true)

func _physics_process(delta: float) -> void:
	if replay_finished:
		# Apply gravity
		velocity.y += gravity * delta
		
		# Apply stronger gravity when falling
		if velocity.y > 0:
			velocity.y += gravity * (fall_gravity_multiplier - 1.0) * delta
		
		# Keep playing appropriate animation based on movement
		update_animation()
		
		# Apply physics
		move_and_slide()

func update_animation() -> void:
	if not is_on_floor():
		if velocity.y < 0:
			animated_sprite.play("jump")
		else:
			animated_sprite.play("fall")
	else:
		if abs(velocity.x) > 10:
			animated_sprite.play("run")
			animated_sprite.flip_h = (velocity.x < 0)
		else:
			animated_sprite.play("idle")

# Fixed the comparison issue in compression function
func compress_last_run_vector2(arr: Array) -> Array:
	if arr.size() <= 1:
		return arr
	
	var last_val = arr[-1]
	var i = arr.size() - 2
	
	while i >= 0:
		var current = arr[i]
		# Compare all relevant fields
		var identical = true
		for key in last_val.keys():
			if key not in current or current[key] != last_val[key]:
				identical = false
				break
				
		if not identical:
			break
		i -= 1
	
	var result = arr.slice(0, i + 2) # Keep one duplicate for smooth transition
	return result
