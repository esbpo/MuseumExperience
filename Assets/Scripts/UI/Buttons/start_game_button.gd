extends Button

func _pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Game/start_area.tscn")
