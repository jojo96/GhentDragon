extends Node2D

# ---------------------------------------------------------
# FONT
# ---------------------------------------------------------

var pixel_font = preload("res://assets/fonts/Minecraft.ttf")

# ---------------------------------------------------------
# BUTTON STYLING FUNCTION
# ---------------------------------------------------------

func style_button(btn: Button):
	# FONT
	btn.add_theme_font_override("font", pixel_font)
	btn.add_theme_font_size_override("font_size", 32)
	btn.add_theme_color_override("font_color", Color.BLACK)
	btn.add_theme_color_override("font_hover_color", Color.BLACK)
	btn.add_theme_color_override("font_pressed_color", Color.BLACK)

	# NORMAL STYLEBOX
	var normal = StyleBoxFlat.new()
	normal.bg_color = Color(0.85, 0.76, 0.65, 0.7)
	normal.border_width_left = 2
	normal.border_width_top = 2
	normal.border_width_right = 2
	normal.border_width_bottom = 2
	normal.border_color = Color(0.30, 0.23, 0.18, 0.8)
	normal.corner_radius_top_left = 10
	normal.corner_radius_top_right = 10
	normal.corner_radius_bottom_left = 10
	normal.corner_radius_bottom_right = 10
	normal.shadow_size = 4
	normal.shadow_color = Color(0, 0, 0, 0.25)
	normal.content_margin_left = 20
	normal.content_margin_right = 20
	normal.content_margin_top = 10
	normal.content_margin_bottom = 10
	btn.add_theme_stylebox_override("normal", normal)

	# HOVER
	var hover = normal.duplicate()
	hover.bg_color = Color(0.90, 0.82, 0.72, 0.75)
	btn.add_theme_stylebox_override("hover", hover)

	# PRESSED
	var pressed = normal.duplicate()
	pressed.bg_color = Color(0.78, 0.68, 0.58, 0.7)
	pressed.shadow_size = 0
	btn.add_theme_stylebox_override("pressed", pressed)


# ---------------------------------------------------------
# VARIABLES
# ---------------------------------------------------------

var buttons = []
var correct_button = null
var current_question_index = 0
var score = 0
var score_label

var sprite_textures = [
	preload("res://assets/sprites/bike.png"),
	preload("res://assets/sprites/waffle.png"),
	preload("res://assets/sprites/speculoos.png"),
	preload("res://assets/sprites/mossles.png"),
	preload("res://assets/sprites/fries.png"),
	preload("res://assets/sprites/flag.png"),
	preload("res://assets/sprites/strawberry.png")
]

var spawn_points = []
var active_sprites = []

var questions = [
	{"question": "Which river flows through Ghent?", "answers": ["Scheldt", "Meuse", "Rhine", "Senne"], "correct": 0},
	{"question": "In the 13th century, Ghent was one of the \n largest cities north of the Alps. Which city was larger?", "answers": ["Cologne", "Moscow", "Paris", "Vienna"], "correct": 2},
	{"question": "During the Middle Ages, Ghent was a leading \n European center for what industry?", "answers": ["Shipbuilding", "Cloth manufacturing", "Mining", "Glassmaking"], "correct": 1},
	{"question": "What nickname is given to the people of Ghent?", "answers": ["Lionhearts", "Canal Walkers", "Stroppendragers", "Iron Guild"], "correct": 2},
	{"question": "Around what year did the history of Ghent \n begin with St Amandus founding an abbey?", "answers": ["800", "630", "1200", "1500"], "correct": 1},
	{"question": "Which two rivers meet at the site \n where Ghent was founded?", "answers": ["Rhine and Meuse", "Danube and Elbe", "Seine and Loire", "Lys and Scheldt"], "correct": 3},
	{"question": "Ghent University was founded in 1817 under which ruler?", "answers": ["Napoleon Bonaparte", "King Leopold I", "King William I \n of the Netherlands", "King Louis XIV"], "correct": 2},
	{"question": "In 1949, who occupied the Gravensteen castle in protest?", "answers": ["Farmers", "Students", "Soldiers", "Merchants"], "correct": 1},
	{"question": "What was one reason for the 1949 Gravensteen protest?", "answers": ["High taxes", "Food shortages", "Housing crisis", "Increase in beer prices"], "correct": 3},
	{"question": "Who were commissioned to paint the Ghent Altarpiece?", "answers": ["Leonardo da Vinci", "Michelangelo", "Raphael", "Jan and Hubert Van Eyck"], "correct": 3},
	{"question": "Which city has the Atomium?", "answers": ["Brussels", "Bruges", "Ghent", "Charleroi"], "correct": 0}
]


# ---------------------------------------------------------
# READY
# ---------------------------------------------------------

func _ready():
	$GrassleiBg.modulate = Color(1, 1, 1, 0.3)

	spawn_points = [$s1, $s2, $s3, $s4]

	spawn_home_button()
	spawn_score_label()
	load_question()


# ---------------------------------------------------------
# ROTATION
# ---------------------------------------------------------

func _process(delta):
	for spr in active_sprites:
		spr.rotation += 4 * delta


# ---------------------------------------------------------
# SCORE LABEL
# ---------------------------------------------------------

func spawn_score_label():
	score_label = Label.new()
	score_label.position = $Score.position
	score_label.add_theme_font_override("font", pixel_font)
	score_label.add_theme_font_size_override("font_size", 32)
	score_label.text = "Score: 0"
	add_child(score_label)


# ---------------------------------------------------------
# LOAD QUESTION
# ---------------------------------------------------------

func load_question():
	spawn_question()
	spawn_options()
	spawn_random_sprites()


func spawn_question():
	var q = questions[current_question_index]
	$Question.text = q["question"]
	$Question.add_theme_font_override("font", pixel_font)
	$Question.add_theme_font_size_override("font_size", 32)

	var bg = StyleBoxFlat.new()
	bg.bg_color = Color.BLACK
	bg.content_margin_left = 20
	bg.content_margin_right = 20
	bg.content_margin_top = 10
	bg.content_margin_bottom = 10
	$Question.add_theme_stylebox_override("normal", bg)


# ---------------------------------------------------------
# OPTIONS
# ---------------------------------------------------------

func spawn_options():
	buttons.clear()

	var q = questions[current_question_index]
	var answers = q["answers"]
	var correct_index = q["correct"]

	buttons.append(_spawn_option($Option1.position, answers[0], correct_index == 0))
	buttons.append(_spawn_option($Option2.position, answers[1], correct_index == 1))
	buttons.append(_spawn_option($Option3.position, answers[2], correct_index == 2))
	buttons.append(_spawn_option($Option4.position, answers[3], correct_index == 3))


func _spawn_option(pos: Vector2, text: String, correct: bool):
	var btn = Button.new()
	btn.position = pos
	btn.size = Vector2(300, 80)
	btn.text = text

	style_button(btn)

	if correct:
		btn.pressed.connect(_correct_answer)
		correct_button = btn
	else:
		btn.pressed.connect(_wrong_answer)

	add_child(btn)
	return btn


# ---------------------------------------------------------
# RANDOM SPRITES
# ---------------------------------------------------------

func spawn_random_sprites():
	for spr in active_sprites:
		spr.queue_free()
	active_sprites.clear()

	var shuffled = sprite_textures.duplicate()
	shuffled.shuffle()
	var chosen = shuffled.slice(0, 4)

	for i in range(4):
		var spr = Sprite2D.new()
		spr.texture = chosen[i]
		spr.position = spawn_points[i].position
		add_child(spr)
		active_sprites.append(spr)


# ---------------------------------------------------------
# ANSWERS
# ---------------------------------------------------------

func _correct_answer():
	score += 1
	score_label.text = "Score: " + str(score)

	_show_feedback()
	await get_tree().create_timer(1.2).timeout
	_next_question()


func _wrong_answer():
	_show_feedback()
	await get_tree().create_timer(1.2).timeout
	_next_question()


func _show_feedback():
	var correct_index = questions[current_question_index]["correct"]

	for i in range(buttons.size()):
		if i == correct_index:
			buttons[i].add_theme_color_override("font_color", Color.GREEN)
		else:
			buttons[i].add_theme_color_override("font_color", Color.RED)


# ---------------------------------------------------------
# NEXT QUESTION
# ---------------------------------------------------------

func _next_question():
	current_question_index += 1

	if current_question_index >= questions.size():
		_show_final_score()
		return

	for b in buttons:
		b.queue_free()

	load_question()


# ---------------------------------------------------------
# FINAL SCORE POPUP
# ---------------------------------------------------------

func _show_final_score():
	# Remove old buttons
	for b in buttons:
		b.queue_free()
	buttons.clear()

	# Create panel
	var panel = Panel.new()
	panel.size = Vector2(600, 300)
	panel.position = Vector2(300, 200)

	var bg = StyleBoxFlat.new()
	bg.bg_color = Color(0, 0, 0, 0.7)
	bg.corner_radius_top_left = 20
	bg.corner_radius_top_right = 20
	bg.corner_radius_bottom_left = 20
	bg.corner_radius_bottom_right = 20
	bg.content_margin_left = 20
	bg.content_margin_right = 20
	bg.content_margin_top = 20
	bg.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", bg)

	add_child(panel)

	# Score label
	var label = Label.new()
	label.text = "Your Score: " + str(score) + " / " + str(questions.size())
	label.add_theme_font_override("font", pixel_font)
	label.add_theme_font_size_override("font_size", 40)
	label.position = Vector2(50, 40)
	panel.add_child(label)

	# Play Again button
	var again = Button.new()
	again.text = "Play Again"
	again.position = Vector2(150, 150)
	again.size = Vector2(300, 60)
	style_button(again)
	again.pressed.connect(_restart_quiz)
	panel.add_child(again)

	# Home button
	var home = Button.new()
	home.text = "Home"
	home.position = Vector2(150, 220)
	home.size = Vector2(300, 60)
	style_button(home)
	home.pressed.connect(_go_home)
	panel.add_child(home)


# ---------------------------------------------------------
# RESTART QUIZ
# ---------------------------------------------------------

func _restart_quiz():
	current_question_index = 0
	score = 0
	score_label.text = "Score: 0"

	# Remove final panel
	for child in get_children():
		if child is Panel:
			child.queue_free()

	load_question()


# ---------------------------------------------------------
# HOME BUTTON
# ---------------------------------------------------------

func spawn_home_button():
	var home = Button.new()
	home.position = $Home.position
	home.size = Vector2(200, 60)
	home.text = "Home"

	style_button(home)

	home.pressed.connect(_go_home)
	add_child(home)


func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")
