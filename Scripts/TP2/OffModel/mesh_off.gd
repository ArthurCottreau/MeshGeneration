class_name MeshOff
extends MeshGenerator

const DATA_START: int = 4 # To ignore top information

@export_file("*.off") var file_path: String

func _generate_mesh(vertices: PackedVector3Array = [], indices: PackedInt32Array = []) -> ArrayMesh:
	var mesh_data: Array[Variant]
	mesh_data.resize(Mesh.ARRAY_MAX)
	
	var raw_mesh_data: PackedStringArray = SaveOffFile.load_off_file(file_path)
	f_verticies = _create_verticies(raw_mesh_data) if vertices.is_empty() else vertices
	f_indices = _create_indices(raw_mesh_data) if indices.is_empty() else indices
	
	mesh_data[Mesh.ARRAY_VERTEX] = f_verticies
	mesh_data[Mesh.ARRAY_INDEX] = f_indices
	mesh_data[Mesh.ARRAY_NORMAL] = _generate_normals()
	
	var mesh: ArrayMesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_data)
	mesh.surface_set_material(0, material)
	
	return mesh

func damage_mesh() -> void:
	var vertices: PackedVector3Array = f_verticies.duplicate()
	var removed: PackedInt32Array
	var indices: Array[int]
	
	var removal_amount: int = floor(vertices.size() / 4.0)
	
	for i in removal_amount:
		vertices.remove_at(vertices.size() - 1)
		removed.append(vertices.size())
	
	for i in range(0, f_indices.size(), 3):
		if removed.has(f_indices[i]) or removed.has(f_indices[i+1]) or removed.has(f_indices[i+2]):
			continue
		
		indices.append(f_indices[i])
		indices.append(f_indices[i+1])
		indices.append(f_indices[i+2])
	
	mesh_inst.mesh = _generate_mesh(vertices, indices)
