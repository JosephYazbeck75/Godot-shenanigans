class_name laser extends Area2D

@export var speed = 600

# makes the laser ascend
func _physics_process(delta):
	global_position.y += delta * -speed

func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

# laser registers damage as soon as it makes contact with the enemy hitbox
func _on_area_entered(area: Area2D) -> void:
	if area is Enemy:
		area.take_damage(1)
		queue_free()
