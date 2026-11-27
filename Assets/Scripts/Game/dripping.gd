extends AudioStreamPlayer3D

var timer_started: bool = false


func _process(_delta: float) -> void:
	if !timer_started:
		var time: float = randf_range(2.0,10.0)
		#print(time)
		$Timer.start(time)
		timer_started = true


func _on_timer_timeout() -> void:
	play()
	timer_started = false
