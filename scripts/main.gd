extends Node2D


func _on_play_button_button_up() -> void:
	
	$Node2D.show()
	



func _on_level_1_button_down() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")


func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")


func _on_level_0_3_pressed() -> void:
	get_tree().change_scene_to_file("res://level0_3.tscn")


func _on_level_5_pressed() -> void:
	get_tree().change_scene_to_file("res://level5.tscn")
