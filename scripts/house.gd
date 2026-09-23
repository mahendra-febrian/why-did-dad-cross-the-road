extends StaticBody2D

var textures = [
	preload("res://assets/graphics/objects/house1.png"), 
	preload("res://assets/graphics/objects/house2.png"), 
	preload("res://assets/graphics/objects/house3.png")
]
func _ready() -> void:
	$Sprite2D.texture = textures.pick_random()
