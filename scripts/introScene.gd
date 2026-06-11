extends Node2D

func _on_yes_pressed():
	get_tree().change_scene_to_file("res://scenes/grasslei.tscn")
	
func _on_no_pressed():
	get_tree().change_scene_to_file("res://scenes/trivia.tscn")

func _ready() -> void:
	await get_tree().create_timer(.2).timeout
	spawn_explosion()

	await get_tree().create_timer(.5).timeout
	spawn_dragon()
	
	await get_tree().create_timer(5).timeout
	var Yes_button = Button.new()
	Yes_button.size = Vector2(250, 80)
	Yes_button.position = $yes.position
	Yes_button.add_theme_font_size_override("font_size", 32)
	Yes_button.text = "Yes please"
	Yes_button.pressed.connect(_on_yes_pressed)
	add_child(Yes_button)
	
	var No_button = Button.new()
	No_button.size = Vector2(250, 80)
	No_button.position = $no.position
	No_button.add_theme_font_size_override("font_size", 32)
	No_button.text = "No, play trivia"
	No_button.pressed.connect(_on_no_pressed)
	add_child(No_button)

	


func spawn_explosion():
	var explosion = preload("res://scenes/explosion.tscn").instantiate()
	add_child(explosion)
	explosion.position = $SpawnPoint.position # choose your spot

func spawn_dragon():
	var dragon = preload("res://scenes/gent_dragon.tscn").instantiate()
	add_child(dragon)
	dragon.position = $SpawnPoint.position # same spot as explosion
	dragon.scale = Vector2(0.4, 0.4) 
	# play voice after dragon appears
	await get_tree().create_timer(0.04).timeout
	dragon.get_node("AudioStreamPlayer2D").play()
	

func _process(delta: float) -> void:
	pass
