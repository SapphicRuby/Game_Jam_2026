extends Area2D

var speed = 60

func _physics_process(delta):
	position += transform.x * speed * delta

func _on_body_entered(body):
	print("You died")
	queue_free()
