extends Area2D
@export var speed = 600

func _physics_process(delta):
	global_position.y += delta * speed

func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

# Enemy laser collision with player
func _on_body_entered(body):
	if body is Player:
		body.take_hit()
		queue_free()

func _on_area_entered(_area):
	pass
