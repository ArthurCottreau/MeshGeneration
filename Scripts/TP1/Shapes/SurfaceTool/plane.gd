extends Node3D

@export var rows: int = 1
@export var columns: int = 2
@export var mesh_scale: Vector3 = Vector3.ONE

@onready var mesh: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	_configure_mesh()

func _configure_mesh() -> void:
	mesh.mesh = _generate_mesh()
	mesh.scale = mesh_scale

func _generate_mesh() -> Mesh:
	var vertices: PackedVector3Array
	
	for row in rows:
		for column in columns:
			var row_pos: int = (row * 2) - rows
			var column_pos: int = (column * 2) - columns
			
			var v1: Vector3 = Vector3(column_pos, row_pos, 0)
			var v2: Vector3 = Vector3(column_pos, row_pos + 2, 0)
			var v3: Vector3 = Vector3(column_pos + 2, row_pos + 2, 0)
			var v4: Vector3 = Vector3(column_pos + 2, row_pos, 0)
			vertices.append_array(MeshTools.add_face(v1, v2, v3, v4))
	
	var st: SurfaceTool = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for vertex in vertices:
		st.add_vertex(vertex)
		st.set_smooth_group(-1)
	
	st.index()
	st.generate_normals()
	return st.commit()
