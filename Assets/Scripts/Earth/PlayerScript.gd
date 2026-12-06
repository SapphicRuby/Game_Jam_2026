class_name Player
extends CharacterBody2D

@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@export var grid: GridCreator
@export var goal: Node2D
@export var floor: Node2D
@export var tutorial: Label
@export var sprite: Sprite2D
var level := 1
var level_node: Node2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("Up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if velocity.x < 0: sprite.flip_h = true
	elif velocity.x > 0: sprite.flip_h = false
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

func _on_goal_body_entered(body: Node2D) -> void:
	if body == self: 
		if level == 1:
			level = 2
			level_node.queue_free()
			grid.level_scene = load("res://Game_Jam_2026/Assets/Prefabs/Earth/Levels/Level_2.tscn")
			goal.position = Vector2(1072, 166)
			grid.blocks_limit = 3
			grid.blocks_left = 3
			tutorial.text = ""
		elif level == 2:
			level = 3
			print(level_node.name)
			level_node.queue_free()
			grid.level_scene = load("res://Game_Jam_2026/Assets/Prefabs/Earth/Levels/Level_3.tscn")
			floor.queue_free()
			goal.position = Vector2(1008, 248)
			grid.blocks_limit = 5
			grid.blocks_left = 5
		else: 
			get_tree().change_scene_to_file("res://Game_Jam_2026/Assets/Scenes/Fire_Scenes/fire_battle/fire_level.tscn")
		position = Vector2(90, 547)
		grid._reset_tiles()


func _on_kill_box_body_entered(body: Node2D) -> void:
	position = Vector2(90, 547)
