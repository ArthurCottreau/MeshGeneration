extends MeshOff

func _create_verticies(mesh_data: PackedStringArray = []) -> PackedVector3Array:
	var vertices: PackedVector3Array
	
	var sizeVertices: int = int(mesh_data[1])
	var vertex_range: int = (sizeVertices * 3) + 2
	
	for i in range(DATA_START, vertex_range, 3):
		var vertex: Vector3
		vertex.x = float(mesh_data[i])
		vertex.y = float(mesh_data[i + 1])
		vertex.z = float(mesh_data[i + 2])
		
		vertices.append(vertex)
	
	vertices = _center_mesh(vertices)
	vertices = _normalize_mesh(vertices)
	return vertices

func _center_mesh(vertices: PackedVector3Array) -> PackedVector3Array:
	var center: Vector3 = Vector3.ZERO
	for vertex in vertices:
		center += vertex / vertices.size()
	
	for i in vertices.size():
		vertices[i] -= center
	
	return vertices

func _normalize_mesh(vertices: PackedVector3Array) -> PackedVector3Array:
	var max_coord: float
	for vertex in vertices:
		var abs_vert: Vector3 = abs(vertex)
		max_coord = max(max_coord, abs_vert.x, abs_vert.y, abs_vert.z)
	
	if max_coord > 0:
		for i in vertices.size():
			vertices[i] /= max_coord
		
	return vertices

func _create_indices(mesh_data: PackedStringArray = []) -> PackedInt32Array:
	var indices: PackedInt32Array
	
	var sizeVertices: int = int(mesh_data[1])
	var start: int = (sizeVertices * 3) + DATA_START
	var index_range: int = mesh_data.size()
	
	for i in range(start, index_range, 4):
		var i0: int = int(mesh_data[i + 1])
		var i1: int = int(mesh_data[i + 2])
		var i2: int = int(mesh_data[i + 3])
		indices.append_array([i0,i2,i1])
	
	return indices
