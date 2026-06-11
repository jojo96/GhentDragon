extends CharacterBody2D

@export var speed := 200
@export var fly_speed := 150

func _physics_process(delta):
	var input = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		input.x += 1
	if Input.is_action_pressed("ui_left"):
		input.x -= 1
	if Input.is_action_pressed("ui_up"):
		input.y -= 1
	if Input.is_action_pressed("ui_down"):
		input.y += 1

	# Flip only the sprite, not the whole dragon
	if input.x > 0:
		$AnimatedSprite2D.flip_h = false
	elif input.x < 0:
		$AnimatedSprite2D.flip_h = true

	velocity = input.normalized() * speed
	move_and_slide()
