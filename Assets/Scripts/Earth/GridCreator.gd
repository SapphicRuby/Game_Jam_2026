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
@export var player: Player
var blocks_left: int
var level_scene: PackedScene = preload("res://Game_Jam_2026/Assets/Prefabs/Earth/Levels/Level_1.tscn")
var level: Node2D
var level_script: Levels

const GRID_CELL = preload("res://Game_Jam_2026/Assets/Prefabs/Earth/BlockPlaceGrid.tscn")

func _ready() -> void:
	print("earth")
	level = level_scene.instantiate()
	player.level_node = level
	$"../Level Placer".add_child.call_deferred(level)
	$"../Level Placer".get_child(0)
	level_script = level as Levels
	blocks_left = blocks_limit
	blocks_left_label.text = str(blocks_left) + "/" + str(blocks_limit)
	_create_grid()
	_set_fixed_blocks()

func _create_grid() -> void:
	columns = width
	for i: int in width * height:
		var grid_cell_node := GRID_CELL.instantiate()
		grid_cell_node.custom_minimum_size = Vector2(cell_width, cell_height)
		add_child(grid_cell_node.duplicate())
	for child in get_children():
		var script: PlaceBlocks = child
		script.index = child.get_index()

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

func _block_cant_be_placed() -> void:
	prompt.text = "BLOCKS CAN ONLY BE PLACED NEXT TO ADJACENT BLOCKS!"
	block_limit_timer.start(2)

func _set_fixed_blocks() -> void:
	for child in get_children():
		var script: PlaceBlocks = child as PlaceBlocks
		for block in level_script.fixed_blocks:
			print(block)
			print(script.index)
			if script.index == block: 
				script.is_fixed = true
				print(script.index)

func _reset_tiles() -> void:
	blocks_left_label.text = str(blocks_left) + "/" + str(blocks_limit)
	level = level_scene.instantiate()
	$"../Level Placer".add_child.call_deferred(level)
	$"../Level Placer".get_child(0)
	level_script = level as Levels
	player.level_node = level
	_set_fixed_blocks()
	for child in get_children():
		var script: PlaceBlocks = child
		script.has_block = false
		script.is_fixed = false
		for block in level_script.fixed_blocks:
			if script.index == block: script.is_fixed = true
		if child.get_child_count() > 0: child.get_child(0).queue_free()

func _on_restart_pressed() -> void:
	blocks_left = blocks_limit
	player.position = Vector2(90, 547)
	blocks_left_label.text = str(blocks_left) + "/" + str(blocks_limit)
	for child in get_children():
		if child.get_child_count() > 0: child.get_child(0).queue_free()
