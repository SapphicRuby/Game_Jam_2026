extends PanelContainer

var style_box: StyleBoxFlat

func _ready() -> void:
	style_box = get_theme_stylebox("panel").duplicate()
	add_theme_stylebox_override("panel", style_box)

func _on_mouse_entered() -> void:
	style_box.bg_color = Color("32323280")

func _on_mouse_exited() -> void:
	style_box.bg_color = Color("32323200")
