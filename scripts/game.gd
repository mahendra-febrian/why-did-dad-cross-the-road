extends Node2D

var car_scene: PackedScene = preload("res://scenes/car.tscn")
var score := 0

func _ready() -> void:
	$CanvasLayer/Level.text = "Level " + str(int(Global.level))
	$Timers/CarTimer.wait_time -= 0.1 * Global.level
	if $Timers/CarTimer.wait_time < 0.2:
		$Timers/CarTimer.wait_time == 0.1

func _on_finish_area_2d_body_entered(_body: Node2D) -> void:
	Global.level += 1
	call_deferred("change_scene")
	
func change_scene() -> void:
	if Global.level > Global.highest_level:
		Global.highest_level = Global.level
	print($Timers/CarTimer.wait_time)
	get_tree().change_scene_to_file("res://scenes/title.tscn")

func _on_car_timer_timeout() -> void:
	var car = car_scene.instantiate() as Area2D
	var car_start_position = $CarsStartPositions.get_children().pick_random() as Marker2D
	
	car.position = car_start_position.position
	car.connect("body_entered", lose)
	
	$Objects/Cars.add_child(car)

func lose(_body) -> void:
	Global.level = 1
	call_deferred("change_scene")
