extends Node2D

@export var AirEnemyScene: PackedScene
@export var AirPlayerScene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$EnemyTimer.start()
	var Player = AirPlayerScene.instantiate()
	Player.position = Vector2(0,10)
	add_child(Player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_enemy_timer_timeout() -> void:
	var enemy = AirEnemyScene.instantiate()
	enemy.position = Vector2(0,0)
	add_child(enemy)
