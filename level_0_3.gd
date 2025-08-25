extends Node2D

@onready var door = $Door
@onready var platform = $elevator

#Door
var DoorEntered
var maxDoorHeight = 32
var currentDoorHeight = 0

#Platform
var platformEntered
var maxPlatformIndex = 84
var currentPlatformIndex = 0

func _ready():
	pass

func _process(delta: float) -> void:
	move_platform()
	if Input.is_action_just_pressed("restart"):
		restart()

func restart():
	print("done")
	get_tree().reload_current_scene()


func _on_door_plate_body_entered(body: Node2D) -> void:
	DoorEntered = true
	


func _on_door_plate_body_exited(body: Node2D) -> void:
	DoorEntered = false

func move_platform():
	
	if DoorEntered and currentDoorHeight < maxDoorHeight:
		door.global_position.y -= 1
		currentDoorHeight += 1
		
	elif not DoorEntered and currentDoorHeight > 0:
		door.global_position.y += 1
		currentDoorHeight -= 1
		
	if platformEntered and currentPlatformIndex < maxPlatformIndex:
		platform.global_position.y -= 1
		currentPlatformIndex += 1
		
	elif not platformEntered and currentPlatformIndex > 0:
		platform.global_position.y += 1
		currentPlatformIndex -= 1


func _on_platform_plate_body_entered(body: Node2D) -> void:
	platformEntered = true


func _on_platform_plate_body_exited(body: Node2D) -> void:
	platformEntered = false


func _on_win_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")


func _on_restart_pressed() -> void:
	restart()


func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
