extends Area3D
class_name PlayerInteractables

# Mesh variable is for testing purposes to check if the player can actually call a function in this script
#@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@export var callback: String
@export var node: Node

func _ready() -> void:
	set_collision_layer_value(8, true)
	set_collision_layer_value(1, false)

func PlayerInteract():
	#mesh_instance_3d.visible = not mesh_instance_3d.visible
	var c: Callable = Callable(node, callback)
	c.call()
