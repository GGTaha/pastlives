extends CharacterBody2D

signal shake

# Ghost settings
@export_category("Ghost Settings")
@export var max_ghosts: int = 1
var active_ghosts: int = 0
var recording = true
var movement_data = []
var GHOST_SCENE = preload("res://scenes/ghost.tscn")

# Movement Parameters
@export_category("Movement")
@export var max_speed: float = 150.0
@export var acceleration: float = 2000.0
@export var friction: float = 1800.0
@export var air_friction: float = 600.0

# Jump Parameters
@export_category("Jump")
@export var jump_force: float = 350
@export var jump_cut_height: float = 0.4
@export var gravity: float = 1800.0
@export var fall_gravity_multiplier: float = 1.5
@export var max_fall_speed: float = 1000.0

# Advanced Jump Features
@export var coyote_time: float = 0.1
@export var jump_buffer_time: float = 0.1

# Internal Variables
var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0
var was_on_floor: bool = false
var just_jumped: bool = false

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Record current state FIRST (as you discovered works best)
	if recording:
		movement_data.append({
			"position": global_position,
			"velocity": velocity,
			"animation": animated_sprite.animation,
			"flip_h": animated_sprite.flip_h
		})
	
	# Handle timers
	coyote_timer -= delta
	jump_buffer_timer -= delta
	
	# Get input and apply movement
	var direction = Input.get_axis("left", "right")
	apply_gravity(delta)
	handle_movement(direction, delta)
	handle_jump()
	move_and_slide()
	
	# Track floor state and update animations
	track_floor_state()
	update_animation(direction)
	
	# Spawn ghost on button press
	if Input.is_action_just_pressed("loop") and active_ghosts < max_ghosts:
		spawn_ghost()
		global_position = get_parent().get_node("RespawnPoint").global_position
	elif Input.is_action_just_pressed("loop"):
		shake.emit
		

func spawn_ghost() -> void:
	if movement_data.size() > 0:
		var ghost = GHOST_SCENE.instantiate()
		get_parent().add_child(ghost)
		ghost.player = self  # Reference to player for ghost tracking
		ghost.start_replay(movement_data)
		movement_data.clear()
		active_ghosts += 1

func ghost_finished() -> void:
	active_ghosts -= 1

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		var grav = gravity
		if velocity.y > 0 or (velocity.y < 0 and not Input.is_action_pressed("jump")):
			grav *= fall_gravity_multiplier
		velocity.y += grav * delta
		velocity.y = min(velocity.y, max_fall_speed)

func handle_movement(direction: float, delta: float) -> void:
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * max_speed, acceleration * delta)
		animated_sprite.flip_h = (direction < 0)
	else:
		var friction_to_apply = friction if is_on_floor() else air_friction
		velocity.x = move_toward(velocity.x, 0, friction_to_apply * delta)

func handle_jump() -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = jump_buffer_time
	
	if jump_buffer_timer > 0 and (is_on_floor() or coyote_timer > 0):
		velocity.y = -jump_force
		jump_buffer_timer = 0
		coyote_timer = 0
		just_jumped = true
	
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= jump_cut_height

func track_floor_state() -> void:
	if was_on_floor and not is_on_floor() and not just_jumped:
		coyote_timer = coyote_time
	
	if is_on_floor():
		just_jumped = false
	
	was_on_floor = is_on_floor()

func update_animation(direction: float) -> void:
	if not is_on_floor():
		animated_sprite.play("jump" if velocity.y < 0 else "fall")
	else:
		animated_sprite.play("idle" if direction == 0 else "run")
