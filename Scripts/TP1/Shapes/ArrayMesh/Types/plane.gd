extends MeshGenerator

@export var rows: int = 1
@export var columns: int = 2

func _create_verticies(_mesh_data: PackedStringArray = []) -> PackedVector3Array:
	var vertices: PackedVector3Array
	
	for row in rows + 1:
		for column in columns + 1:
			var row_pos: int = (row * 2) - rows
			var column_pos: int = (column * 2) - columns
			
			var vert: Vector3 = Vector3(column_pos, row_pos, 0)
			vertices.append(vert)
	
	return vertices

func _create_indices(_mesh_data: PackedStringArray = []) -> PackedInt32Array:
	var indices: PackedInt32Array
	
	for row in rows:
		for column in columns:
			var top_curr: int = (row * (columns + 1)) + column
			var top_next: int = top_curr + (columns + 1)
			var bottom_curr: int = top_curr + 1
			var bottom_next: int = top_next + 1
			
			indices.append_array([top_curr, top_next, bottom_curr])
			indices.append_array([bottom_curr, top_next, bottom_next])
	
	return indices
