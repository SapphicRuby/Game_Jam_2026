extends Area2D

var damage = 10
var distance = 10
var enemy = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirEnemy.tscn")
var player = preload("res://Game_Jam_2026/Assets/Scenes/Air Scenes/AirPlayer.tscn")
var attackLevel = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta):
	pass
	



func _on_body_entered(body: Node2D) -> void:
	#print("An enemy has entered")
	if body.is_in_group("Enemies"):
		print("An enemy has entered")
		body.health = body.health - damage
		print("The enemy has " + str(body.health))
		print(str(damage))
