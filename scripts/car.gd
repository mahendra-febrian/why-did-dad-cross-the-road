extends Area2D

var direction = Vector2.LEFT
var speed = 100
var colors = [
			preload("res://assets/graphics/cars/green.png"), 
			preload("res://assets/graphics/cars/red.png"), 
			preload("res://assets/graphics/cars/yellow.png"), 
			]

func _ready() -> void:
	if randi_range(0,100) < 25:
		$HonkAudio.play()
	if position.x < 0:
		direction.x = 1
		$Sprite2D.flip_h = true
	$Sprite2D.texture = colors.pick_random()
	speed = randi_range(25, 50) * Global.level

func _process(delta: float) -> void:
	position += direction * speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
