@tool
class_name GridCreator
extends GridContainer

@export var width: float:
	set(value):
		width = value
		_remove_grid()
		_create_grid()
@export var height: float:
	set(value):
		height = value
		_remove_grid()
		_create_grid()
@export var cell_width: float:
	set(value):
		cell_width = value
		_remove_grid()
		_create_grid()
@export var cell_height: float:
	set(value):
		cell_height = value
		_remove_grid()
		_create_grid()
@export var prompt: Label
@export var block_limit_timer: Timer
@export var blocks_left_label: Label
@export var blocks_limit: int
var blocks_left: int

const GRID_CELL = preload("res://Game_Jam_2026/Assets/Prefabs/Earth/BlockPlaceGrid.tscn")

func _ready() -> void:
	blocks_left = blocks_limit
	blocks_left_label.text = str(blocks_left) + "/" + str(blocks_limit)
	_create_grid()

func _create_grid() -> void:
	columns = width
	for i: int in width * height:
		var grid_cell_node := GRID_CELL.instantiate()
		grid_cell_node.custom_minimum_size = Vector2(cell_width, cell_height)
		add_child(grid_cell_node.duplicate())
	for child in get_children():
		var script: PlaceBlocks = child
		script.index = child.get_index() - 462

func _remove_grid() -> void:
	for node in get_children():
		node.queue_free()

func _change_limit_label(change: int) -> void:
	blocks_left += change
	blocks_left_label.text = str(blocks_left) + "/" + str(blocks_limit)

func _block_limit_reached() -> void:
	prompt.text = "BLOCK LIMIT REACHED!"
	block_limit_timer.start(1)

func _on_block_limit_timeout() -> void:
	prompt.text = ""
