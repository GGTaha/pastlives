extends Node2D

@onready var door = $Door
@onready var elevator = $elevator
@onready var lefter = $lefter


var DoorEnt = false
var LefterEnt = false
var ElevatorEnt = false

var maxDoorInd = 32
var maxLefterInd = 32
var maxElevatorEnt = 88

var curDoorInd = 0
var curLefterInd = 0
var curElevatorInd = 0

func _process(delta: float) -> void:
	move_platform()
	if Input.is_action_just_pressed("restart"):
		restart()
		
func restart():
	print("done")
	get_tree().reload_current_scene()

func move_platform():
	if DoorEnt and curDoorInd < maxDoorInd:
		door.global_position.y -= 1
		curDoorInd += 1
	elif not DoorEnt and curDoorInd > 0:
		door.global_position.y += 1
		curDoorInd -= 1

	# Handle Lefter Movement
	if LefterEnt and curLefterInd < maxLefterInd:
		lefter.global_position.x -= 1
		curLefterInd += 1
	elif not LefterEnt and curLefterInd > 0:
		lefter.global_position.x += 1
		curLefterInd -= 1

	# Handle Elevator Movement
	if ElevatorEnt and curElevatorInd < maxElevatorEnt:
		elevator.global_position.y -= 1
		curElevatorInd += 1
	elif not ElevatorEnt and curElevatorInd > 0:
		elevator.global_position.y += 1
		curElevatorInd -= 1
	
	

func _on_door_plate_body_entered(body: Node2D) -> void:
	DoorEnt = true
	print(DoorEnt)


func _on_door_plate_body_exited(body: Node2D) -> void:
	DoorEnt = false
	print(DoorEnt)


func _on_lefter_plate_body_entered(body: Node2D) -> void:
	LefterEnt = true
	print(LefterEnt)


func _on_lefter_plate_body_exited(body: Node2D) -> void:
	LefterEnt = false
	print(LefterEnt)


func _on_elevator_plate_body_entered(body: Node2D) -> void:
	ElevatorEnt = true
	print(ElevatorEnt)


func _on_elevator_plate_body_exited(body: Node2D) -> void:
	ElevatorEnt = false
	print(ElevatorEnt)



func _on_win_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/win.tscn")


func _on_restart_pressed() -> void:
	restart()


func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
