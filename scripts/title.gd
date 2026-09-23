extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HighestLevel.text = "Highest Level: " + str(int(Global.highest_level))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("up"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	if Input.is_action_just_pressed("down"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	if Input.is_action_just_pressed("left"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	if Input.is_action_just_pressed("right"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
