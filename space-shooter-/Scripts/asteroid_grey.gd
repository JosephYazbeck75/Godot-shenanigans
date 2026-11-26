class_name asteroid_grey extends Area2D

signal killed(points)

@export var rotation_speed: float = 10.0
@export var speed = -400
@export var health = 2
@export var points  = 100

# Asteroid descneding and rotating 
func _physics_process(delta):
	global_position.y += delta * -speed
	rotation_degrees += rotation_speed * delta
func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

# Asteroid damage taken (doesn't matter anyway since it shouldn't be able to die)
func die():
	queue_free()
	killed.emit(points)
	
func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

# Registration for when the asteroid hits the player ship
func _on_body_entered(body):
	if body is Player:
		body.take_hit()
		die()


func _on_killed(_points: Variant) -> void:
	pass # Replace with function body.
