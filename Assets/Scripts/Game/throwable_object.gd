extends RigidBody3D
class_name ThrowableObject
var mesh_name: String
var col_name: String


func _ready() -> void:
	var mesh: MeshInstance3D = MeshInstance3D.new()
	mesh.mesh = load("res://Assets/Resources/Meshes/can.tres")
	var col: CollisionShape3D = CollisionShape3D.new()
	col.shape = load("res://Assets/Resources/Meshes/can_col.tres")
	add_child(mesh)
	add_child(col)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
