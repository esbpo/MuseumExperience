extends RigidBody3D
class_name ThrowableObject
var mesh_name: String
var col_name: String


func _ready() -> void:
	pass


func create(mesh_name: String) -> void:
	col_name = mesh_name + "_col"

	var mesh: MeshInstance3D = MeshInstance3D.new()
	mesh.mesh = load("res://Assets/Resources/Meshes/"+mesh_name+".tres")
	
	var col: CollisionShape3D = CollisionShape3D.new()
	col.shape = load("res://Assets/Resources/Meshes/"+col_name+".tres")
	
	add_child(mesh)
	add_child(col)
	
	# Cannot push others but can be pushed
	collision_mask = 1
	collision_layer = 0
	
	physics_material_override = load("res://Assets/Resources/Materials/bouncy.tres")


func _process(delta: float) -> void:
	if linear_velocity.is_zero_approx() and angular_velocity.is_zero_approx():
		var despawn_timer = Timer.new()
		despawn_timer.timeout.connect(_on_despawn_timeout)
		
		add_child(despawn_timer)
		despawn_timer.start(3)


func _on_despawn_timeout() -> void:
	queue_free()
