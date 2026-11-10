extends Button

@export var scene: String

func _pressed() -> void:
	get_tree().change_scene_to_file(scene)
