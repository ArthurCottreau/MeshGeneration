extends Node3D

@export var radius: float = 1
@export var height: float = 1.25
@export var truncated_height: float = 0.5
@export var meridiens: int = 15
@export var mesh_scale: Vector3 = Vector3.ONE

@onready var mesh: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	_configure_mesh()

func _configure_mesh() -> void:
	mesh.mesh = _generate_mesh()
	mesh.scale = mesh_scale

func _generate_mesh() -> ArrayMesh:
	var vertices: PackedVector3Array
	
	var new_height: float = height - truncated_height
	var height_bottom: float = -height / 2
	var height_top: float = new_height + height_bottom
	var radius_top: float = radius * truncated_height / height
	
	# Prevents from truncating more than the cone's height
	if new_height < 0:
		height_top = height_bottom
		radius_top = radius
	
	var top: Vector3 = Vector3(0, height_top, 0) # Top Center vertex
	var bottom: Vector3 = Vector3(0, height_bottom, 0) # Bottom Center vertex
	
	for m in meridiens:
		var curr_theta: float = (TAU * m) / meridiens
		var next_theta: float = (TAU * (m + 1)) / meridiens
		
		var v1: Vector3 = _get_cylinder_point(curr_theta, height_top, radius_top)
		var v2: Vector3 = _get_cylinder_point(next_theta, height_top, radius_top)
		var v3: Vector3 = _get_cylinder_point(curr_theta, height_bottom, radius)
		var v4: Vector3 = _get_cylinder_point(next_theta, height_bottom, radius)
		
		# Side faces
		vertices.append_array(MeshTools.add_face(v2, v1, v3, v4))
		# Top faces
		vertices.append_array(MeshTools.add_vert(v1, v2, top))
		# Bottom faces
		vertices.append_array(MeshTools.add_vert(v4, v3, bottom))
	
	var st: SurfaceTool = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for vertex in vertices:
		st.add_vertex(vertex)
		st.set_smooth_group(-1)
	
	st.index()
	st.generate_normals()
	return st.commit()

func _get_cylinder_point(theta: float, c_height: float, c_radius: float) -> Vector3:
	var x: float = cos(theta) * c_radius
	var y: float = c_height
	var z: float = sin(theta) * c_radius
	return Vector3(x, y, z)
