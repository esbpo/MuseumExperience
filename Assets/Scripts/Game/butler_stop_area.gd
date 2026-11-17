extends Area3D

@onready var butler: Node3D = $"../ButlerNpc"

func _on_area_entered(area: Area3D) -> void:
	if area.name == "DetectionArea":
		butler.StopMoving()
