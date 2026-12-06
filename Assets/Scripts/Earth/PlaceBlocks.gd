class_name PlaceBlocks
extends PanelContainer

var style_box: StyleBoxFlat
var box: Node2D
var grid: GridCreator
var index: int
var is_fixed := false
var has_block := false
const BOX := preload("res://Game_Jam_2026/Assets/Prefabs/Earth/Block.tscn")

func _ready() -> void:
	style_box = get_theme_stylebox("panel").duplicate()
	add_theme_stylebox_override("panel", style_box)
	grid = get_parent()

func _on_mouse_entered() -> void:
	style_box.bg_color = Color("32323280")
	print(index)

func _on_mouse_exited() -> void:
	style_box.bg_color = Color("32323200")

func _on_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton: return
	if event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if box == null:
				if _can_place():
					if grid.blocks_left > 0:
						if !is_fixed:
							box = BOX.instantiate()
							add_child(box)
							box.position = Vector2.ZERO
							grid._change_limit_label(-1)
							has_block = true
					else: grid._block_limit_reached()
				else: grid._block_cant_be_placed()
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		if event.pressed:
			if box != null: 
				box.queue_free()
				has_block = false
				grid._change_limit_label(1)

func _can_place() -> bool:
	var adjacent_tile: PlaceBlocks
	if index >= grid.columns * (grid.height-1): return true
	adjacent_tile = get_parent().get_child(index-1)
	if adjacent_tile.has_block: return true
	if adjacent_tile.is_fixed: return true
	adjacent_tile = get_parent().get_child(index+1)
	if adjacent_tile.has_block: return true
	if adjacent_tile.is_fixed: return true
	adjacent_tile = get_parent().get_child(index-grid.columns)
	if adjacent_tile.has_block: return true
	if adjacent_tile.is_fixed: return true
	adjacent_tile = get_parent().get_child(index+grid.columns)
	if adjacent_tile.has_block: return true
	if adjacent_tile.is_fixed: return true
	return false
