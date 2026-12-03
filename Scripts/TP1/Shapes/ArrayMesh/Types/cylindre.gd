extends MeshGenerator

@export var radius: float = 1
@export var height: float = 1.25
@export var meridiens: int = 15

func _create_verticies(_mesh_data: PackedStringArray = []) -> PackedVector3Array:
	var vertices: PackedVector3Array
	
	var top_center: Vector3 = Vector3(0, height / 2, 0)
	var bottom_center: Vector3 = Vector3(0, -height / 2, 0)
	
	for i in meridiens:
		var theta: float = (TAU * i) / meridiens
		vertices.append(_get_cylinder_point(theta, height))
		vertices.append(_get_cylinder_point(theta, -height))
	
	vertices.append(top_center)
	vertices.append(bottom_center)
	
	return vertices

func _create_indices(_mesh_data: PackedStringArray = []) -> PackedInt32Array:
	var indices: PackedInt32Array
	
	var top_center: int = meridiens * 2
	var bottom_center: int = (2 * meridiens) + 1
	
	for i in meridiens:
		var next: int = (i + 1) % meridiens
		
		var top_curr: int = i * 2
		var top_next: int = next * 2
		var bottom_curr: int = (i * 2) + 1
		var bottom_next: int = (next * 2) + 1
		
		indices.append_array([top_curr, bottom_curr, top_next])
		indices.append_array([top_next, bottom_curr, bottom_next])
		
		indices.append_array([top_center, top_curr, top_next])
		indices.append_array([bottom_center, bottom_next, bottom_curr])
	
	return indices

func _get_cylinder_point(theta: float, c_height: float) -> Vector3:
	var x: float = cos(theta) * radius
	var y: float = c_height / 2
	var z: float = sin(theta) * radius
	return Vector3(x, y, z)
