class_name Levels
extends Node2D

var grid_script: GridCreator
var grid: GridContainer
@export var fixed_blocks: Array[int]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grid = get_tree().root.get_child(0) as GridContainer
	grid_script = grid
