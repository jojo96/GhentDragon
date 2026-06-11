extends Node2D

var dragon_ref
var current_index = 0

var postcards = [
	{"node": "now", "image": "res://assets/sprites/grav2.jpg", "caption": "Gravensteen Today.\nClick image to close"},
	{"node": "1870", "image": "res://assets/sprites/grav1870.jpg", "caption": "Gravensteen in 1870.\nClick image to close"},
	{"node": "1888", "image": "res://assets/sprites/grav1888to97.jpg", "caption": "Gravensteen 1888–1897.\nClick image to close"},
	{"node": "1909", "image": "res://assets/sprites/grav1909.jpg", "caption": "Gravensteen in 1909.\nClick image to close"},
	{"node": "funfact", "image": "res://assets/sprites/gravBeer.jpg", "caption": "Fun Fact: Fueled by outrage over a beer tax \n hike, 1949 students occupied the Gravensteen,\n battled police and fire hoses!\nClick image to close"}
]


func _ready():
	_hide_thumbnails()

	# PopupPanel is at ROOT level
	$CanvasLayer/PopupPanel.visible = false

	$Camera2D.zoom = Vector2(0.9, 0.9)
	dragon_ref = spawn_dragon()

	$AudioStreamPlayer2D.play()
	$AudioStreamPlayer2D.finished.connect(_on_audio_finished)

	_connect_thumbnails()

	# Correct CloseButton path
	$CanvasLayer/PopupPanel/CloseButton.pressed.connect(_close_postcard)

	# Correct Home button path
	$home.pressed.connect(_go_home)
	$Home2.pressed.connect(_go_home)


# ---------------------------------------------------------
# DRAGON
# ---------------------------------------------------------

func spawn_dragon():
	var dragon = preload("res://scenes/gent_dragon.tscn").instantiate()
	add_child(dragon)
	dragon.position = $DragonStart.position
	dragon.scale = Vector2(0.4, 0.4)
	return dragon


func fly_dragon_to(pos: Vector2, duration := 1.0):
	if dragon_ref == null:
		return
	var tween = create_tween()
	tween.tween_property(dragon_ref, "position", pos, duration)


# ---------------------------------------------------------
# AUDIO FINISHED → SHOW THUMBNAILS
# ---------------------------------------------------------

func _on_audio_finished():
	_show_thumbnails()


func _hide_thumbnails():
	var box = $CanvasLayer/VBoxContainer
	box.get_node("now").visible = false
	box.get_node("1870").visible = false
	box.get_node("1888").visible = false
	box.get_node("1909").visible = false
	box.get_node("funfact").visible = false


func _show_thumbnails():
	var box = $CanvasLayer/VBoxContainer
	box.get_node("now").visible = true
	box.get_node("1870").visible = true
	box.get_node("1888").visible = true
	box.get_node("1909").visible = true
	box.get_node("funfact").visible = true


# ---------------------------------------------------------
# THUMBNAILS
# ---------------------------------------------------------

func _connect_thumbnails():
	var box = $CanvasLayer/VBoxContainer

	for i in range(postcards.size()):
		var node_name = postcards[i]["node"]
		var btn = box.get_node(node_name)
		var index = i

		btn.mouse_entered.connect(func():
			fly_dragon_to(btn.global_position + btn.size * 0.5, 0.8)
		)

		btn.pressed.connect(func():
			_open_postcard(index)
		)


# ---------------------------------------------------------
# POSTCARD POPUP
# ---------------------------------------------------------

func _open_postcard(index):
	current_index = index
	var data = postcards[index]

	$CanvasLayer/PopupPanel/Frame.texture = load(data["image"])
	$CanvasLayer/PopupPanel/Caption.text = data["caption"]

	if data["node"] == "funfact":
		$CanvasLayer/PopupPanel/Caption.add_theme_color_override("font_color", Color.YELLOW)
	else:
		$CanvasLayer/PopupPanel/Caption.add_theme_color_override("font_color", Color.WHITE)

	$CanvasLayer/PopupPanel.visible = true
	_animate_postcard()

	fly_dragon_to($CanvasLayer/PopupPanel.global_position + Vector2(200, -100), 1.2)


func _animate_postcard():
	var panel = $CanvasLayer/PopupPanel

	panel.self_modulate = Color(1, 1, 1, 0)
	panel.position.y += 40

	var tween = create_tween()
	tween.tween_property(panel, "self_modulate", Color(1, 1, 1, 1), 0.4)
	tween.tween_property(panel, "position:y", panel.position.y - 40, 0.4)


func _close_postcard():
	$CanvasLayer/PopupPanel.visible = false


# ---------------------------------------------------------
# HOME BUTTON
# ---------------------------------------------------------

func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")
