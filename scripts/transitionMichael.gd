extends Node2D

func _ready():
	var audio = get_node_or_null("AudioStreamPlayer2D")
	print("AUDIO NODE = ", audio)

	if audio == null:
		print("ERROR: Audio node not found!")
		return

	audio.play()
	audio.finished.connect(_on_audio_finished)


func _on_audio_finished():
	fade_to_night()


func fade_to_night():
	var fade = $ColorRect
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 3.0)
	tween.finished.connect(func():
		get_tree().change_scene_to_file("res://scenes/michaelNight.tscn")
	)
