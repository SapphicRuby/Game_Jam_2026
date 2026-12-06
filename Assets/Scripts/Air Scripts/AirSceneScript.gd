extends Node2D

var enemy = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirEnemy.tscn")
var player = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirPlayer.tscn")
var randomNum = 0
var playerInstance = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_enemy_timer_randomiser()
	playerInstance = player.instantiate()
	playerInstance.position = Vector2(0,10)
	add_child(playerInstance)
	randomNum = randi_range(1,2)
	randomize()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _enemy_timer_randomiser():
	if randomNum == 1 and playerInstance.currentattackLevel < 4:
		$EnemyTimerTimer.start(randf_range(0.1,0.7))
	elif randomNum == 2 and playerInstance.currentattackLevel < 5:
		$EnemyTimer.start(randf_range(0.7, 1.2))
	else:
		$EnemyTimer.start(randf_range(0.5,0.9))
	
	
func _on_enemy_timer_timeout() -> void:
	#print("Timer has ended")
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	$Player/Path2D/PathFollow2D.progress = rng.randf_range(0, 9632)
	var enemyInstance = enemy.instantiate()
	enemyInstance.global_position = $Player/Path2D/PathFollow2D.global_position
	enemyInstance.healthDepleted.connect(_on_enemy_health_depleted)
	add_child(enemyInstance)
	randomNum = randi_range(1,3)
	#print("Random Number is : " + str(randomNum))
	_enemy_timer_randomiser()


func _on_enemy_timer_timer_timeout() -> void:
	$EnemyTimer.start(randf_range(0.7, 1.2))
	#print("TimerTimer has ended")
	
func _on_enemy_health_depleted():
	playerInstance.EXP += 2
	print(str(playerInstance.EXP))
	
	
	
	#Need to add soon:
	#Multiple "levels" to the attack you get, ending in being able to break a door?
	#Player health
	#EXP system, then level up attack
	#You 2 seem smart enough to figure something out
	
	
	
	


func _on_goal_body_entered(body: Node2D) -> void:
	if body == playerInstance:
		get_tree().change_scene_to_file("res://Game_Jam_2026/Assets/Scenes/Earth Scene.tscn")
