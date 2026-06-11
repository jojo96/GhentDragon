extends Node2D

# Declare placeholder FIRST
func _placeholder():
	print("Feature coming soon!")


func _go_history():
	get_tree().change_scene_to_file("res://scenes/grasslei.tscn")

func _go_gravensteen():
	get_tree().change_scene_to_file("res://scenes/gravensteen.tscn")

func _go_trivia():
	get_tree().change_scene_to_file("res://scenes/trivia.tscn")
	
func _go_mic():
	get_tree().change_scene_to_file("res://scenes/michael.tscn")
	
func _go_gra():
	get_tree().change_scene_to_file("res://scenes/michaelNight.tscn")

func _go_credits():
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
	
func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")


func _ready():
	spawn_menu_buttons()
	


func spawn_menu_buttons():
	var labels = [
		"History",
		"Gravensteen",
		"Play Trivia",
		"St.Michael's",
		"Night Life",
		"Credits"
	]

	var callbacks = [
		_go_history,
		_go_gravensteen,
		_go_trivia,
		_go_mic,
		_go_gra,
		_go_credits,
		
	]

	var start_x = 100
	var start_y = 220
	var spacing_x = 350
	var spacing_y = 150

	var index = 0

	for row in range(2):
		for col in range(3):
			var btn = Button.new()
			btn.text = labels[index]
			btn.size = Vector2(300, 80)
			btn.position = Vector2(
				start_x + col * spacing_x,
				start_y + row * spacing_y
			)
					
			var style = StyleBoxFlat.new()
			var pixel_font = preload("res://assets/fonts/Minecraft.ttf")
			btn.add_theme_font_override("font", pixel_font)
			btn.add_theme_font_size_override("font_size", 48)
			btn.add_theme_color_override("font_color", Color.BLACK)
			style.bg_color = Color("8fcffa40")
			style.border_width_left = 2
			style.border_width_top = 2
			style.border_width_right = 2
			style.border_width_bottom = 2
			style.border_color = Color("#4e3b2f")
			style.corner_radius_top_left = 10
			style.corner_radius_top_right = 10
			style.corner_radius_bottom_left = 10
			style.corner_radius_bottom_right = 10
			style.shadow_size = 4
			style.shadow_color = Color(0, 0, 0, 0.25)
			
			btn.add_theme_stylebox_override("normal", style)
			
			
			btn.pressed.connect(callbacks[index])
			add_child(btn)

			index += 1
