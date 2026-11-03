extends RigidBody3D
class_name ThrowableObject
var speed_tresh: int
var despawn_timer: Timer

func _ready() -> void:
	pass


func create(mesh_name: String, min_speed: int = 0.5) -> void:
	var col_name: String = mesh_name + "_col"
	speed_tresh = min_speed

	var mesh: MeshInstance3D = MeshInstance3D.new()
	mesh.mesh = load("res://Assets/Resources/Meshes/"+mesh_name+".tres")
	
	var col: CollisionShape3D = CollisionShape3D.new()
	col.shape = load("res://Assets/Resources/Meshes/"+col_name+".tres")
	
	despawn_timer = Timer.new()
	despawn_timer.timeout.connect(_on_despawn_timeout)
		
	add_child(mesh)
	add_child(col)
	add_child(despawn_timer)
	
	# Cannot push others but can be pushed
	collision_mask = 1
	collision_layer = 0
	
	physics_material_override = load("res://Assets/Resources/Materials/bouncy.tres")


func _process(delta: float) -> void:
	if (abs(linear_velocity.length_squared()) < speed_tresh
			and abs(angular_velocity.length_squared()) < speed_tresh
			and despawn_timer.is_stopped()):
		despawn_timer.start(0.5)


func _on_despawn_timeout() -> void:
	queue_free()
