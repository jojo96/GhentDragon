extends Node2D

func _ready():
	# Reset fade to transparent
	$ColorRect.modulate.a = 0.0
	$Home.pressed.connect(_go_home)
	$Home2.pressed.connect(_go_home)
	# Start audio
	$AudioStreamPlayer2D.play()

	# Start slow fade immediately
	fade_slow()

	# When audio finishes → change scene
	$AudioStreamPlayer2D.finished.connect(_on_audio_finished)


func fade_slow():
	var fade = $ColorRect
	var tween = create_tween()

	# Fade duration YOU choose (in seconds)
	var fade_duration = 12.0   # ← change this to any value you want

	tween.tween_property(fade, "modulate:a", 1.0, fade_duration)


func _on_audio_finished():
	get_tree().change_scene_to_file("res://scenes/michaelNight.tscn")

func _go_home():
	get_tree().change_scene_to_file("res://scenes/loadingScreen.tscn")
