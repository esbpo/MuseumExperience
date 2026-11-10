extends Button

func _pressed() -> void:
	get_tree().quit()


func _on_sub_viewport_container_mouse_entered() -> void:
	print("Mouse entered")
