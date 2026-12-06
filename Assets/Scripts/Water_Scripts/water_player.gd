extends CharacterBody2D

@onready var map = get_tree().get_first_node_in_group("map")

@export var speed = 400
@export var rotation_speed = 1.5

var rotation_direction = 0

func get_input():
	rotation_direction = Input.get_axis("Left", "Right")
	velocity = transform.x * Input.get_axis("Down", "Up") * speed


func _physics_process(delta):
	get_input()
	rotation += rotation_direction * rotation_speed * delta
	move_and_slide()


func _input(event):
	if event.is_action_pressed("Open Map"):
		map.visible = !map.visible

func _on_goal_body_entered(body: Node2D) -> void:
	print(body.name)
	if body == self:
		get_tree().change_scene_to_file("res://Game_Jam_2026/Assets/Scenes/Air Scenes/Air Scene.tscn")
