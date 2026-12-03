class_name MeshTools

static func add_face(v1: Vector3, v2: Vector3, v3: Vector3, v4: Vector3) -> PackedVector3Array:
	var vertices: PackedVector3Array
	vertices.append_array([v1, v2, v3])
	vertices.append_array([v3, v4, v1])
	return vertices

static func add_vert(v1: Vector3, v2: Vector3, v3: Vector3) -> PackedVector3Array:
	var vertices: PackedVector3Array
	vertices.append_array([v1, v2, v3])
	return vertices
