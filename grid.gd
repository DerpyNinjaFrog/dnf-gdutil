class_name Grid extends RefCounted

var region : Rect2i
var size : Vector2i

var cells : Array[Array] = []

func _init(grid_size: Vector2i, default_data = null) -> void:
	size = grid_size
	var row := []
	row.resize(size.x)
	row.fill(default_data)
	cells.resize(size.y)
	cells.fill(row)

func get_cellv(at_position: Vector2i):
	return get_cell(at_position.x, at_position.y)

func get_cell(at_x: int, at_y: int):
	return cells[at_y][at_x]

func set_cellv(at_position: Vector2i, to):
	set_cell(at_position.x, at_position.y, to)

func set_cell(at_x: int, at_y: int, to):
	cells[at_y][at_x] = to
