extends Node2D

var dragon_ref   # store the dragon so we can move it later

func _ready():
	for child in get_tree().root.get_children():
		if child != self:
			child.queue_free()

	# Camera setup
	$Camera2D.position = Vector2(576, 324)
	$Camera2D.zoom = Vector2(0.6, 0.6)

	# Spawn dragon
	dragon_ref = spawn_dragon()
	#fly_dragon(dragon_ref)
	$HomeMain.pressed.connect(_go_home)
	$Home2.pressed.connect(_go_home)
	# Play narration
	$AudioStreamPlayer2D.play()
	$AudioStreamPlayer2D.finished.connect(_on_audio_finished)


# ---------------------------------------------------------
# DRAGON
# ---------------------------------------------------------

func spawn_dragon():
	var dragon = preload("res://scenes/gent_dragon.tscn").instantiate()
	add_child(dragon)
	dragon.position = $DragonStart.position
	dragon.scale = Vector2(0.7, 0.7)
	return dragon


func fly_dragon(dragon):
	var tween = create_tween()
	tween.tween_property(
		dragon,
		"position",
		$DragonEnd.position,
		12.0
	)


# Move dragon to a button when hovered
func fly_dragon_to(target_pos):
	if dragon_ref == null:
		return
	var tween = create_tween()
	tween.tween_property(dragon_ref, "position", target_pos, 1.2)


# ---------------------------------------------------------
# BUTTONS
# ---------------------------------------------------------

func _on_audio_finished():
	spawn_next_button()
	spawn_home_button()


func spawn_next_button():
	var btn = Button.new()
	btn.text = "Visit Gravensteen"
	btn.position = $next.position
	btn.size = Vector2(500, 100)
	btn.add_theme_font_size_override("font_size", 44)

	# Hover → dragon flies to button
	btn.mouse_entered.connect(func():
		fly_dragon_to(btn.position)
	)

	# Click → go to next scene
	btn.pressed.connect(_go_to_gravensteen)

	add_child(btn)


func spawn_home_button():
	var btn = Button.new()
	btn.text = "St.Michael's Bridge"
	btn.position = $home.position
	btn.size = Vector2(500, 100)
	btn.add_theme_font_size_override("font_size", 44)

	# Hover → dragon flies to button
	btn.mouse_entered.connect(func():
		fly_dragon_to(btn.position)
	)

	# Click → go home
	btn.pressed.connect(_go_m)

	add_child(btn)


# ---------------------------------------------------------
# SCENE CHANGES
# ---------------------------------------------------------

func _go_to_gravensteen():
	get_tree().change_scene_to_file("res://scenes/gravensteen.tscn")

func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")

func _go_m():
	get_tree().change_scene_to_file("res://scenes/michael.tscn")
