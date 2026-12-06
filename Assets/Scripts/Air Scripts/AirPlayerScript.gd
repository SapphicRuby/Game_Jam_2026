extends CharacterBody2D

#Speed variable, an INT
@export var speed = 400
var attack = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirPlayerAttack.tscn")
var mousePosition : Vector2
@export var currentattackLevel = 1
var previousAttackLevel = 0
@onready var attack_point = $AttackPoint
var attackInstance = null
@export var EXP = 0
var levelRequirements = [10, 20, 40, 60, 100]
var currentRequirement = 0
var enemy = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirEnemy.tscn")
var attackDamage = 10
var playerHealth = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AttackTimer.start()
	#enemy.healthDepleted.connect(_on_enemy_health_depleted)
	currentRequirement = levelRequirements[0]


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
	if EXP >= currentRequirement:
		#set previous attack to current
		previousAttackLevel = currentattackLevel
		#update current attack level
		currentattackLevel += 1
		#set new exp requirement to next in array
		currentRequirement = levelRequirements[currentattackLevel-1]
		print(str(currentattackLevel))
		#if the previous and current are different and their is an attack
	if previousAttackLevel != currentattackLevel and attackInstance != null:
		attackInstance.damage = attackDamage * (currentattackLevel/2.0)
		previousAttackLevel = currentattackLevel
		print(str(attackInstance.damage))
	if playerHealth == 0:
		queue_free()


func _on_attack_timer_timeout() -> void:
	attackInstance = attack.instantiate()
	attackInstance.damage = attackDamage * (currentattackLevel/2.0)
	var mouse_direction = (get_global_mouse_position() - global_position).normalized()
	
	get_tree().current_scene.add_child(attackInstance)
	
	attackInstance.global_position = attack_point.global_position
	attackInstance.rotation = mouse_direction.angle()
	$AttackRuntimeTimer.start()
	$AttackTimer.start()


func _on_attack_runtime_timer_timeout() -> void:
	attackInstance.queue_free()
