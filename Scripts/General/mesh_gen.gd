class_name MeshGenerator
extends Node3D

@export var material: StandardMaterial3D

var f_verticies: PackedVector3Array
var f_indices: PackedInt32Array

@onready var mesh_inst: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	_configure_mesh()

func _configure_mesh() -> void:
	mesh_inst.mesh = _generate_mesh()

func _generate_mesh(_vertices: PackedVector3Array = [], _indices: PackedInt32Array = []) -> ArrayMesh:
	var mesh_data: Array[Variant]
	mesh_data.resize(Mesh.ARRAY_MAX)
	
	f_verticies = _create_verticies()
	f_indices = _create_indices()
	
	mesh_data[Mesh.ARRAY_VERTEX] = f_verticies
	mesh_data[Mesh.ARRAY_INDEX] = f_indices
	mesh_data[Mesh.ARRAY_NORMAL] = _generate_normals()
	
	var mesh: ArrayMesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_data)
	mesh.surface_set_material(0, material)
	
	return mesh

func _create_verticies(_mesh_data: PackedStringArray = []) -> PackedVector3Array:
	return PackedVector3Array()

func _create_indices(_mesh_data: PackedStringArray = []) -> PackedInt32Array:
	return PackedInt32Array()

# https://iquilezles.org/articles/normals/
func _generate_normals() -> PackedVector3Array:
	var normals: PackedVector3Array
	normals.resize(f_verticies.size())
	
	for i in range(0, f_indices.size(), 3):
		var i0: int = f_indices[i]
		var i1: int = f_indices[i + 1]
		var i2: int = f_indices[i + 2]
		
		var edge1: Vector3 = f_verticies[i0] - f_verticies[i1]
		var edge2: Vector3 = f_verticies[i2] - f_verticies[i1]
		var face_normal: Vector3 = edge1.cross(edge2)
		
		normals[i0] += face_normal
		normals[i1] += face_normal
		normals[i2] += face_normal
	
	for normal in normals: normal.normalized()
	
	return normals
