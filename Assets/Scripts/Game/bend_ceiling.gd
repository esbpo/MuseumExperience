extends MeshInstance3D

func _ready() -> void:
	var surface_array = []
	surface_array.resize(Mesh.ARRAY_MAX)
	var verts = PackedVector3Array()
	var uvs = PackedVector2Array()
	var normals = PackedVector3Array()
	var indices = PackedInt32Array()
	
	var thisrow = 0
	var prevrow = 0
	var point = 0
	
	var angle: float = PI/2
	var radius: float = .3
	var rows: int = 64
	var segments: int = 64
	for i in range(rows+1):
		for j in range(segments+1):
			var v = (float(i)/rows)
			var u = (float(j)/segments)
			
			var y = cos(abs(j-segments/2.)/(segments/2.)*angle)*radius
			
			var vert: Vector3 = Vector3(2.*i/rows, y, 2.*j/segments)
			verts.append(vert)
			normals.append(vert.normalized())
			uvs.append(Vector2(u,v))
			point += 1
			
			if i > 0 and j > 0:
				indices.append(prevrow + j - 1)
				indices.append(prevrow + j)
				indices.append(thisrow + j - 1)

				indices.append(prevrow + j)
				indices.append(thisrow + j)
				indices.append(thisrow + j - 1)
		prevrow = thisrow
		thisrow = point
	
	surface_array[Mesh.ARRAY_VERTEX] = verts
	surface_array[Mesh.ARRAY_TEX_UV] = uvs
	surface_array[Mesh.ARRAY_NORMAL] = normals
	surface_array[Mesh.ARRAY_INDEX] = indices
	
	# No blendshapes, lods, or compression used.
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, surface_array)
	ResourceSaver.save(mesh, "res://Assets/Resources/Meshes/ceiling.tres", ResourceSaver.FLAG_COMPRESS)
