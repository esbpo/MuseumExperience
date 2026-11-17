extends RigidBody3D
class_name ThrowableObject
var speed_tresh: int
var despawn_timer: Timer
var icon
var object_name

func _ready() -> void:
	pass


func create(mesh_name: String, min_speed: int = 0.5, scene: bool = false) -> void:
	object_name = mesh_name
	var col_name: String = mesh_name + "_col"
	speed_tresh = min_speed

	if scene:
		var mesh: PackedScene = load("res://Assets/Resources/Meshes/"+mesh_name+".tscn")
		var loadedmesh: Node3D = mesh.instantiate()
		add_child(loadedmesh)
	else:
		# Mesh
		var mesh: MeshInstance3D = MeshInstance3D.new()
		mesh.mesh = load("res://Assets/Resources/Meshes/"+mesh_name+".tres")
		add_child(mesh)
	
	# CollisionShape
	var col: CollisionShape3D = CollisionShape3D.new()
	col.shape = load("res://Assets/Resources/Meshes/"+col_name+".tres")
	# Despawn Timer
	despawn_timer = Timer.new()
	despawn_timer.timeout.connect(_on_despawn_timeout)
	
	icon = load("res://Assets/Resources/Textures/"+mesh_name+".png")
	
	add_child(col)
	add_child(despawn_timer)
	
	# Can't push others but can be pushed itself
	collision_mask = 1
	collision_layer = 0
	
	physics_material_override = load("res://Assets/Resources/Materials/bouncy.tres")


func _process(delta: float) -> void:
	if (abs(linear_velocity.length_squared()) < speed_tresh
			and abs(angular_velocity.length_squared()) < speed_tresh
			and despawn_timer.is_stopped()): # If not moving and timer isn't started
		despawn_timer.start(0.5)


func _on_despawn_timeout() -> void:
	queue_free()
