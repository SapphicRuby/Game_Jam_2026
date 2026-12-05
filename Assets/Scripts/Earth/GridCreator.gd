@tool
extends GridContainer

@export var width := 5:
	set(value):
		width = value
		_remove_grid()
		_create_grid()
@export var height := 5:
	set(value):
		height = value
		_remove_grid()
		_create_grid()
@export var cell_width := 100:
	set(value):
		cell_width = value
		_remove_grid()
		_create_grid()
@export var cell_height := 100:
	set(value):
		cell_height = value
		_remove_grid()
		_create_grid()

var coords: Vector2i

const GRID_CELL = preload("res://Game_Jam_2026/Assets/Prefabs/BlockPlaceGrid.tscn")

func _ready() -> void:
	_create_grid()

func _create_grid() -> void:
	columns = width
	for i in width * height:
		var grid_cell_node := GRID_CELL.instantiate()
		grid_cell_node.custom_minimum_size = Vector2(cell_width, cell_height)
		add_child(grid_cell_node.duplicate())
		
func _remove_grid() -> void:
	for node in get_children():
		node.queue_free()
