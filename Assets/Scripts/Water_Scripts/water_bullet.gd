extends Area2D

var speed = 60

func _ready():
	$DeleteTimer

func _physics_process(delta):
	position += transform.x * speed * delta

func _on_body_entered(body):
	if body.is_in_group("player"):
		print("You died")
	queue_free()

func _on_delete_timer_timeout():
	queue_free()
