extends Node

const PAUSE_AUDIO = preload("uid://ke22ll337seu")
const UNPAUSE_AUDIO = preload("uid://b7v1x555moy03")

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if get_tree().paused:
			audio_stream_player.stream = UNPAUSE_AUDIO
		else:
			audio_stream_player.stream = PAUSE_AUDIO
		audio_stream_player.play()
		get_tree().paused = not get_tree().paused
