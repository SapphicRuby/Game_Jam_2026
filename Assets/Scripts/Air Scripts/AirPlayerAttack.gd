extends Area2D

var damage = 5
var distance = 20
@export var Enemy: PackedScene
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
		Enemy.health = Enemy.health - damage
		print(str(Enemy.health))
