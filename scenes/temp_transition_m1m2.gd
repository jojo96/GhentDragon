extends Node2D

func _ready():
	# Force both images to fill the entire viewport
	var vp_size = get_viewport_rect().size
	$DayImage.size = vp_size
	$NightImage.size = vp_size

	# Correct starting alpha
	$DayImage.modulate.a = 1.0
	$NightImage.modulate.a = 0.0

	# Start audio
	$AudioStreamPlayer2D.play()

	# Begin fade
	crossfade()

	# Connect audio finished
	$AudioStreamPlayer2D.finished.connect(_on_audio_finished)


func crossfade():
	var tween = create_tween()
	var fade_duration = 8.0

	tween.tween_property(
		$NightImage,
		"modulate:a",
		1.0,
		fade_duration
	)


func _on_audio_finished():
	get_tree().change_scene_to_file("res://scenes/michaelNight.tscn")
