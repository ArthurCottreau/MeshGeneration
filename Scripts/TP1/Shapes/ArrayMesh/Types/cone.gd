extends MeshGenerator

@export var radius: float = 1
@export var height: float = 1.25
@export var truncated_height: float = 0.5
@export var meridiens: int = 15

func _create_verticies(_mesh_data: PackedStringArray = []) -> PackedVector3Array:
	var vertices: PackedVector3Array
	
	var new_height: float = height - truncated_height
	var height_bottom: float = -height / 2
	var height_top: float = new_height + height_bottom
	var radius_top: float = (radius * truncated_height) / height
	
	if new_height < 0:
		height_top = height_bottom
		radius_top = radius
	
	var top_center: Vector3 = Vector3(0, height_top, 0) # Top Center vertex
	var bottom_center: Vector3 = Vector3(0, height_bottom, 0) # Bottom Center vertex
	
	for i in meridiens:
		var theta: float = (TAU * i) / meridiens
		vertices.append(_get_cylinder_point(theta, height_top, radius_top))
		vertices.append(_get_cylinder_point(theta, height_bottom, radius))
	
	vertices.append(top_center)
	vertices.append(bottom_center)
	
	return vertices

func _create_indices(_mesh_data: PackedStringArray = []) -> PackedInt32Array:
	var indices: PackedInt32Array
	
	var top_center: int = meridiens * 2
	var bottom_center: int = (meridiens * 2) + 1
	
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

func _get_cylinder_point(theta: float, c_height: float, c_radius: float) -> Vector3:
	var x: float = cos(theta) * c_radius
	var y: float = c_height
	var z: float = sin(theta) * c_radius
	return Vector3(x, y, z)
