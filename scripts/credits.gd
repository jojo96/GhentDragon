extends Node2D

var dragon_container: Node2D
var dragon: CharacterBody2D
var target_pos: Vector2
var speed: float = 120.0

# Safe movement box inside 1152×648
const MIN_X := -200
const MAX_X := 520
const MIN_Y := 0
const MAX_Y := 200

func _ready() -> void:
	dragon_container = $DragonContainer
	$Home.pressed.connect(_go_home)
	# Fixes bottom-right offset
	dragon_container.position = Vector2.ZERO

	spawn_dragon()

	# IMPORTANT: delay first target pick to avoid freeze
	await get_tree().process_frame
	pick_new_target()


func spawn_dragon() -> void:
	dragon = preload("res://scenes/gent_dragon.tscn").instantiate()
	dragon_container.add_child(dragon)
	dragon.position = Vector2.ZERO
	dragon.scale = Vector2(0.4, 0.4)


func pick_new_target() -> void:
	target_pos = Vector2(
		randf_range(MIN_X, MAX_X),
		randf_range(MIN_Y, MAX_Y)
	)


func _process(delta: float) -> void:
	var dir: Vector2 = target_pos - dragon_container.position

	if dir.length() < 10.0:
		pick_new_target()
		return

	var vel: Vector2 = dir.normalized() * speed

	# Flip sprite (no changes to gent_dragon)
	if vel.x > 0:
		dragon.get_node("AnimatedSprite2D").flip_h = false
	elif vel.x < 0:
		dragon.get_node("AnimatedSprite2D").flip_h = true

	# Move container
	dragon_container.position += vel * delta

	# Clamp to safe box
	dragon_container.position.x = clamp(dragon_container.position.x, MIN_X, MAX_X)
	dragon_container.position.y = clamp(dragon_container.position.y, MIN_Y, MAX_Y)

func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")
