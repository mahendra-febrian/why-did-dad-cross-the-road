extends StaticBody2D

var textures = [
	preload("res://assets/graphics/objects/green car.png"), 
	preload("res://assets/graphics/objects/red car.png"), 
	preload("res://assets/graphics/objects/taxi.png")
]
func _ready() -> void:
	$Sprite2D.texture = textures.pick_random()
