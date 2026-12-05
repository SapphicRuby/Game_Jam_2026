extends Node2D

var bullet_scene = preload("res://Game_Jam_2026/Assets/Scenes/Water_Scenes/bullet_patern_1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	shoot()

func shoot():
	var bullet = bullet_scene.instantiate()
	
	var player = get_tree().get_first_node_in_group("player")
	
	if player == null:
		return
	
	get_tree().current_scene.add_child.call_deferred(bullet)
	   
	bullet.global_position = global_position
	bullet.look_at(player.global_position)


func _on_shoot_timer_timeout():
	shoot()
