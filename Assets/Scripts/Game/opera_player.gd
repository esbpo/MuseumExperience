extends AudioStreamPlayer3D

@export var track: int = 0

func _ready() -> void:
	if track != 0:
		var loaded_track: AudioStreamMP3 = Preload.operas[track]
		stream = loaded_track
		play(loaded_track.loop_offset)
