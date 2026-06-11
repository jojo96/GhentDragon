extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$Home.pressed.connect(_go_home)
	var img = get_viewport().get_texture().get_image()
	img.save_png("res://michaelNight_export.png")


func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
