extends Node3D

@export var parralele: int = 15
@export var meridiens: int = 15
@export var radius: float = 1.0
@export var mesh_scale: Vector3 = Vector3.ONE

@onready var mesh: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	_configure_mesh()

func _configure_mesh() -> void:
	mesh.mesh = _generate_mesh()
	mesh.scale = mesh_scale

func _generate_mesh():
	var vertices: PackedVector3Array
	
	for i in meridiens:
		var curr_theta: float = (PI * i) / meridiens
		var next_theta: float = (PI * (i + 1)) / meridiens
		
		for j in parralele:
			var curr_phi: float = (TAU * j) / parralele
			var next_phi: float = (TAU * (j + 1)) / parralele
			
			var v1: Vector3 = _get_sphere_point(curr_theta, curr_phi)
			var v2: Vector3 = _get_sphere_point(curr_theta, next_phi)
			var v3: Vector3 = _get_sphere_point(next_theta, curr_phi)
			var v4: Vector3 = _get_sphere_point(next_theta, next_phi)
			
			if i == 0:
				vertices.append_array(MeshTools.add_vert(v3, v4, v1)) # Top of sphere
			elif i == meridiens:
				vertices.append_array(MeshTools.add_vert(v3, v2, v1)) # Bottom of sphere
			else:
				vertices.append_array(MeshTools.add_face(v2, v1, v3, v4))
	
	var st: SurfaceTool = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for vertex in vertices:
		st.add_vertex(vertex)
		st.set_smooth_group(-1)
	
	st.index()
	st.generate_normals()
	return st.commit()

func _get_sphere_point(theta: float, phi: float) -> Vector3:
	var x: float = sin(theta) * cos(phi)
	var y: float = cos(theta)
	var z: float = sin(theta) * sin(phi)
	return Vector3(x,y,z) * radius
