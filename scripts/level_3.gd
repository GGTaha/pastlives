extends Node2D
var R_isEntered = false
var L_isEntered = false 
@onready var L_elevator =  $"left_elevator"
@onready var R_elevator =  $right_elevator
var R_ElevatorMaxHeight = 41
var R_ElevatorCurrentHeight = 0
var L_ElevatorMaxHeight = 50
var L_ElevatorCurrentHeight = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	R_move_platform()
	L_move_platform()
	if Input.is_action_just_pressed("restart"):
		restart()
	pass


func restart():
	print("done")
	get_tree().reload_current_scene()

func R_move_platform():
	#print(R_isEntered)

	if R_isEntered and R_ElevatorCurrentHeight < R_ElevatorMaxHeight:
		R_elevator.global_position.y -= 1
		R_ElevatorCurrentHeight += 1
	elif not R_isEntered and R_ElevatorCurrentHeight > 0:
		R_elevator.global_position.y +=    1
		R_ElevatorCurrentHeight -= 1
		
func L_move_platform():
	#print(L_isEntered)

	if L_isEntered and L_ElevatorCurrentHeight < L_ElevatorMaxHeight:
		L_elevator.global_position.y -= 1
		L_ElevatorCurrentHeight += 1
	elif not L_isEntered and L_ElevatorCurrentHeight > 0:
		L_elevator.global_position.y += 1
		L_ElevatorCurrentHeight -= 1


func _on_left_plate_body_entered(body):
	L_isEntered = true
	pass # Replace with function body.


func _on_left_plate_body_exited(body):
	L_isEntered = false
	pass # Replace with function body.


func _on_right_plate_body_entered(body):
	R_isEntered = true
	
	pass # Replace with function body.




func _on_right_plate_body_exited(body):
	R_isEntered = false
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	restart()


func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_area_2d_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/win.tscn")
