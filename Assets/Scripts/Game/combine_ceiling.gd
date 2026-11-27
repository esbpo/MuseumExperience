extends MeshInstance3D

func _ready() -> void:
	var surface_array = []
	surface_array.resize(Mesh.ARRAY_MAX)
	
	var self_mesh: ArrayMesh = mesh
	var other_mesh: BoxMesh = $StaticBody3D/MeshInstance3D.mesh
	
	var arrays = other_mesh.get_mesh_arrays()
	
	var new = PackedVector3Array()
	for v in arrays[Mesh.ARRAY_VERTEX]:
		new.append(v + Vector3(1,0.4,1))
	arrays[Mesh.ARRAY_VERTEX] = new
	
	new = PackedVector2Array()
	for v in arrays[Mesh.ARRAY_TEX_UV]:
		new.append(v + Vector2(1,1))
	arrays[Mesh.ARRAY_TEX_UV] = new
	
	new = PackedVector3Array()
	for v in arrays[Mesh.ARRAY_NORMAL]:
		new.append(v + Vector3(1,0.4,1))
	arrays[Mesh.ARRAY_NORMAL] = new
	
	self_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	ResourceSaver.save(mesh, "res://Assets/Resources/Meshes/ceiling2.tres", ResourceSaver.FLAG_COMPRESS)
