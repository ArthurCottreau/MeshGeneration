class_name MeshOff
extends MeshGenerator

const DATA_START: int = 4 # To ignore top information

@export_file("*.off") var file_path: String

func _generate_mesh() -> ArrayMesh:
	var mesh_data: Array[Variant]
	mesh_data.resize(Mesh.ARRAY_MAX)
	
	var raw_mesh_data: PackedStringArray = SaveOffFile.load_off_file(file_path)
	f_verticies = _create_verticies(raw_mesh_data)
	f_indices = _create_indices(raw_mesh_data)
	
	mesh_data[Mesh.ARRAY_VERTEX] = f_verticies
	mesh_data[Mesh.ARRAY_INDEX] = f_indices
	mesh_data[Mesh.ARRAY_NORMAL] = _generate_normals()
	
	var mesh: ArrayMesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_data)
	mesh.surface_set_material(0, material)
	
	return mesh
