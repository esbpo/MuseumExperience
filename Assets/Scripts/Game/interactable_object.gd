extends Area3D
class_name PlayerInteractables

# Mesh variable is for testing purposes to check if the player can actually call a function in this script
#@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@export var callback: Callable

func PlayerInteract():
	#mesh_instance_3d.visible = not mesh_instance_3d.visible
	pass
