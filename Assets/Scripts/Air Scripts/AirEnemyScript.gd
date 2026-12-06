extends CharacterBody2D

@export var speed = 200
@export var direction = 0
var health = 10
signal healthDepleted
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _look_at_player():
	direction = position.direction_to(get_parent().get_node("Player").position)
	#print(str(direction))
	


func _physics_process(delta):
	_look_at_player()
	velocity = direction * speed
	move_and_slide()
	_on_health_Loss()
	

func _on_health_Loss():
	if health <= 0:
		healthDepleted.emit()
		queue_free()
