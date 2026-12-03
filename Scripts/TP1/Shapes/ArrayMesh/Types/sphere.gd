extends MeshGenerator

@export var radius: float = 1.0
@export var parralele: int = 15
@export var meridiens: int = 15

func _create_verticies(_mesh_data: PackedStringArray = []) -> PackedVector3Array:
	var vertices: PackedVector3Array
	
	vertices.append(_get_sphere_point(0.0, 0.0)) # Top center
	
	for m in range(1, meridiens):
		var theta: float = (PI * m) / meridiens
		
		for p in parralele:
			var phi: float = (TAU * p) / parralele
			vertices.append(_get_sphere_point(theta, phi))
	
	vertices.append(_get_sphere_point(PI, 0.0)) # Bottom center
	
	return vertices

func _create_indices(_mesh_data: PackedStringArray = []) -> PackedInt32Array:
	var indices: PackedInt32Array
	
	for p in parralele:
		var next: int = (p + 1) % parralele
		var bottom_curr: int = p + 1
		var bottom_next: int = next + 1
		
		indices.append_array([0, bottom_curr, bottom_next])
	
	for m in range(meridiens - 2):
		var top_row: int = (m * parralele) + 1
		var bottom_row: int = ((m + 1) * parralele) + 1
		
		for p in parralele:
			var next: int = (p + 1) % parralele
			var top_curr: int = top_row + p
			var top_next: int = top_row + next
			var bottom_curr: int = bottom_row + p
			var bottom_next: int = bottom_row + next
			
			indices.append_array([top_curr, bottom_curr, top_next])
			indices.append_array([top_next, bottom_curr, bottom_next])
	
	var bottom: int = ((meridiens - 1) * parralele) + 1
	var last_row: int = ((meridiens - 2) * parralele) + 1
	
	for p in parralele:
		var next: int = (p + 1) % parralele
		var bottom_curr: int = last_row + p
		var bottom_next: int = last_row + next
		
		indices.append_array([bottom, bottom_next, bottom_curr])
	
	return indices

func _get_sphere_point(theta: float, phi: float) -> Vector3:
	var x: float = sin(theta) * cos(phi)
	var y: float = cos(theta)
	var z: float = sin(theta) * sin(phi)
	return Vector3(x,y,z) * radius
