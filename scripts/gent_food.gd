extends Node2D

var foods = [
	{"name": "Waterzooi", "image": "res://assets/sprites/food/waterzooi.jpg"},
	{"name": "Cuberdons", "image": "res://assets/sprites/food/cuberdons.jpg"}
]

var index := 0

func _ready():
	$FoodTimer.wait_time = 2.5   # seconds per food
	
	$FoodTimer.start()
	_show_food()

func _on_FoodTimer_timeout():
	index += 1
	if index >= foods.size():
		index = 0
	_show_food()

func _show_food():
	var food = foods[index]
	var tex = load(food["image"])
	var img = tex.get_image()
	img.resize(200, 200)  # desired size
	$FoodImage.texture = ImageTexture.create_from_image(img)
	$FoodLabel.text = food["name"]


func _on_food_timer_timeout() -> void:
	pass # Replace with function body.
