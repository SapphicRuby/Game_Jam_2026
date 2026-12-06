extends Node2D

var bullet_pattern1 = preload("res://Game_Jam_2026/Assets/Scenes/Water_Scenes/bullet_patern_1.tscn")

var shooting_distance = 500
var can_shoot = false

func _ready():
	$VisibleOnScreenNotifier2D.screen_entered.connect(_on_screen_entered)
	$VisibleOnScreenNotifier2D.screen_exited.connect(_on_screen_exited)

func _on_screen_entered():
	can_shoot = true

func _on_screen_exited():
	can_shoot = false

func shoot():
	var bullet = bullet_pattern1.instantiate()
	
	var player = get_tree().get_first_node_in_group("player")
	
	if player == null:
		return
	
	get_tree().current_scene.add_child.call_deferred(bullet)
	   
	bullet.global_position = global_position
	bullet.look_at(player.global_position)


func _on_shoot_timer_timeout():
	if can_shoot == true:
		shoot()
