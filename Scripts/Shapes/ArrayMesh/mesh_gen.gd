class_name MeshGenerator
extends Node3D

@export var mesh_scale: Vector3 = Vector3.ONE

@onready var mesh_inst: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	_configure_mesh()

func _configure_mesh() -> void:
	mesh_inst.mesh = _generate_mesh()
	mesh_inst.scale = mesh_scale

func _generate_mesh() -> ArrayMesh:
	var mesh_data: Array[Variant]
	
	mesh_data.resize(Mesh.ARRAY_MAX)
	mesh_data[Mesh.ARRAY_VERTEX] = _create_verticies()
	mesh_data[Mesh.ARRAY_INDEX] = _create_indices()
	
	var mesh: ArrayMesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_data)
	return mesh

func _create_verticies() -> PackedVector3Array:
	return PackedVector3Array()

func _create_indices() -> PackedInt32Array:
	return PackedInt32Array()
