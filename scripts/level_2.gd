extends Node2D
var isEntered = false
@onready var elevator =  $elevator

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("restart"):
		restart()
	move_platform()


func _on_pressure_plate_body_entered(body):
	isEntered = true
	print("high") # Replace with function body.


func _on_pressure_plate_body_exited(body):
	isEntered = false
	
	print("low") # Replace with function body.
func move_platform():
	if elevator.global_position.y < 117 and not isEntered:
		elevator.global_position.y += 1
	elif isEntered and elevator.global_position.y > 25:
		elevator.global_position.y -= 1


func _on_area_2d_body_entered(body):
	get_tree().change_scene_to_file("res://level0_3.tscn")
	
func restart():
	print("done")
	get_tree().reload_current_scene()
	


func _on_restart_pressed() -> void:
	restart()


func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
