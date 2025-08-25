extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("restart"):
		restart()
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	
func restart():
	print("done")
	get_tree().reload_current_scene()


func _on_restart_pressed() -> void:
	restart()


func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
