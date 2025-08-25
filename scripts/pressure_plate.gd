extends Area2D
@onready var anim_sprite = $AnimatedSprite2D
@export var press = "press"
@export var released = "released"
@export var color = "red"

# Called when the node enters the scene tree for the first time.
func _ready():
	anim_sprite.play(color)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	anim_sprite.play(press)
	pass # Replace with function body.


func _on_body_exited(body):
	anim_sprite.play(released)
	
	pass # Replace with function body.
