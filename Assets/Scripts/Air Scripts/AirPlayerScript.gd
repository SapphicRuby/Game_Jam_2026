extends CharacterBody2D

#Speed variable, an INT
@export var speed = 400
@export var attack: PackedScene
var mousePosition : Vector2

@onready var attack_point = $AttackPoint

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AttackTimer.start()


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


func _on_attack_timer_timeout() -> void:
	var attackInstance = attack.instantiate()
	
	var mouse_direction = (get_global_mouse_position() - global_position).normalized()
	
	get_tree().current_scene.add_child(attackInstance)
	
	attackInstance.global_position = attack_point.global_position
	attackInstance.rotation = mouse_direction.angle()
	
	$AttackTimer.start()
