extends Node3D

signal TP2_tab_entered
signal TP2_tab_exited

const EXPORT_PATH: String = "res://output.off"

var model_list: Dictionary[int,String] = {
	1 : "uid://k37l58eripe1",
	2 : "uid://bbh3ofhpifeio",
	3 : "uid://b1kns5hy6mwjb",
	4 : "uid://beiloembp4lmj",
	5 : "uid://c3tvl51r1y4uf",
	6 : "uid://tmwwd8axngyg",
	7 : "uid://bblnl5txk6fu1",
	8 : "uid://dsxx6dqbfb0fi",
	9 : "uid://b1d1u3illn76o",
}

var speed: Vector2

@onready var pivot = $Pivot

func _process(delta: float) -> void:
	if not speed: return
	pivot.rotate_x(speed.x * delta)
	pivot.rotate_y(speed.y * delta)

func load_model(id: int) -> void:
	var existing_models: Array[Node] = pivot.get_children()
	if existing_models:
		existing_models.back().queue_free()
	
	var model: Node3D = load(model_list[id]).instantiate()
	pivot.add_child(model)

func export_model() -> void:
	var existing_models: Array[Node] = pivot.get_children()
	if not existing_models: return
	
	var model: Node3D
	model = existing_models.back()
	if model is not MeshOff: return
	model = existing_models.back()
	
	var verticies: PackedVector3Array = model.f_verticies
	var indices: PackedInt32Array = model.f_indices
	
	SaveOffFile.export_off_file(EXPORT_PATH, verticies, indices)

func damage_model() -> void:
	var existing_models: Array[Node] = pivot.get_children()
	if not existing_models: return
	
	var model: Node3D
	model = existing_models.back()
	if model is not MeshOff: return
	model = existing_models.back()
	
	model.damage_mesh()

func set_viewport_draw(mode: int) -> void:
	var viewport: Viewport = get_viewport()
	viewport.debug_draw = mode as Viewport.DebugDraw

func change_x_speed(arg: int) -> void:
	speed.x = arg * 0.25

func change_y_speed(arg: int) -> void:
	speed.y = arg * 0.25

func change_zoom(arg: float) -> void:
	pivot.scale = Vector3(arg, arg, arg)

func tab_changed(tab: int) -> void:
	if tab == 1:
		TP2_tab_entered.emit()
	else:
		TP2_tab_exited.emit()
