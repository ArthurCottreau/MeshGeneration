class_name SaveOffFile

static func load_off_file(path: String) -> PackedStringArray:
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)
	if not file: return []
	
	var raw_data: String = file.get_as_text()
	if not raw_data: return []
	
	var split_data: PackedStringArray = raw_data.split("\n", false)
	var final_data: PackedStringArray
	
	for data in split_data:
		var new_split: PackedStringArray = data.split(" ", false)
		final_data.append_array(new_split)
	
	return final_data

static func export_off_file(path: String, vertices: PackedVector3Array, indices: PackedInt32Array) -> void:
	var output: String = "OFF\n" + str(vertices.size()) + " " + str(int(indices.size() / 3.0)) + " 0"
	
	for vertex in vertices:
		output += "\n" + str(vertex.x) + " " + str(vertex.y) + " " + str(vertex.z)
	
	for i in range(0, indices.size(), 3):
		output += "\n3 " + str(indices[i]) + " " + str(indices[i + 2]) + " " + str(indices[i + 1])
	
	var file: FileAccess = FileAccess.open(path, FileAccess.WRITE)
	if not file: return
	
	file.store_line(output)
