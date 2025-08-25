extends StaticBody2D

@export var color = "blue"
@onready var sprite = $AnimatedSprite2D

func _ready():
	sprite.play(color)
	
