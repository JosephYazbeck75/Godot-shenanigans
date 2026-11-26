class_name asteroid_brown extends Area2D

var pMeteorEffect :=preload("res://Scenes/meteor_effect.tscn")
signal killed(points)

@export var rotation_speed: float = 10.0
@export var speed = -400
@export var health = 2
@export var points  = 100

func _physics_process(delta):
	global_position.y += delta * -speed
	rotation_degrees += rotation_speed * delta
func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

func die():
	queue_free()
	killed.emit(points)

func take_damage(amount):
	health -= amount
	if health <= 0:
		var effect = pMeteorEffect.instance()
		effect.position = position
		get_parent().add_child(effect)
		
		die()

func _on_body_entered(body):
	if body is Player:
		body.take_hit()
		die()
