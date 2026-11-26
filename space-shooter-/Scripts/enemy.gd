class_name Enemy extends Area2D

signal killed(points)

@export var speed = -400
@export var health = 2
@export var points  = 100

func _physics_process(delta):
	global_position.y += delta * -speed

func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

func die():
	queue_free()
	killed.emit(points)

func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

func _on_body_entered(body):
	if body is Player and not body.invincible:
		body.take_hit()
		die()
