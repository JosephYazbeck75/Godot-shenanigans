extends Area2D

@export var rotation_speed: float = 10.0
@export var speed = -400
@export var health = 2
@export var points  = 0

func _physics_process(delta):
	global_position.y += delta * -speed
	rotation_degrees += rotation_speed * delta
	
func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

func die():
	queue_free()

func _on_body_entered(body):
	if body is Player:
		die()
