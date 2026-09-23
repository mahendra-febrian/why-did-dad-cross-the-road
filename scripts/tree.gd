extends StaticBody2D

var textures = [
	preload("res://assets/graphics/objects/tree1.png"), 
	preload("res://assets/graphics/objects/tree2.png"), 
]
func _ready() -> void:
	$Sprite2D.texture = textures.pick_random()
