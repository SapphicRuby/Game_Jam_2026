extends PanelContainer

var style_box: StyleBoxFlat
var box: Node2D
var grid: GridCreator
const BOX := preload("res://Game_Jam_2026/Assets/Prefabs/Earth/Block.tscn")

func _ready() -> void:
	style_box = get_theme_stylebox("panel").duplicate()
	add_theme_stylebox_override("panel", style_box)
	grid = get_parent()

func _on_mouse_entered() -> void:
	style_box.bg_color = Color("32323280")

func _on_mouse_exited() -> void:
	style_box.bg_color = Color("32323200")

func _on_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton: return
	if event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if box == null:
				if grid.blocks_left > 0:
					box = BOX.instantiate()
					add_child(box)
					box.position = Vector2(-204, -224)
					grid._change_limit_label(-1)
				else: grid._block_limit_reached()
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		if event.pressed:
			if box != null: 
				box.queue_free()
				grid._change_limit_label(1)
