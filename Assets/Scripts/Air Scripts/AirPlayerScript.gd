extends CharacterBody2D

#Speed variable, an INT
@export var speed = 400
var minDistance = 75
var maxDistance = 75
var PlayerCursor = find_child("PlayerCursor")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
#Called every physics frame
func get_input():
	#Assign the current input direction to a variable
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	#Multiply the speed by the direction to get velocity
	velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
