extends StaticBody2D

var textures = [
	preload("res://assets/graphics/objects/box1.png"), 
	preload("res://assets/graphics/objects/box2.png"), 
	preload("res://assets/graphics/objects/box3.png")
]
func _ready() -> void:
	$Sprite2D.texture = textures.pick_random()
