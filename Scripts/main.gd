extends Node3D

var model_list: Dictionary[int,String] = {
	1 : "uid://k37l58eripe1",
	2 : "uid://bbh3ofhpifeio",
	3 : "uid://b1kns5hy6mwjb",
	4 : "uid://beiloembp4lmj",
	5 : "uid://c3tvl51r1y4uf"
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

func set_viewport_draw(mode: int) -> void:
	var viewport: Viewport = get_viewport()
	viewport.debug_draw = mode as Viewport.DebugDraw

func change_x_speed(arg: int) -> void:
	speed.x = arg * 0.25

func change_y_speed(arg: int) -> void:
	speed.y = arg * 0.25
