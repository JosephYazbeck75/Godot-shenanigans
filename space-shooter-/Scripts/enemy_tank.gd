class_name enemy_tank extends Enemy

func _physics_process(delta):
	global_position.y += delta * -speed

func _on_visible_on_screen_on_notifier_2d_screen_exited():
	queue_free()

# Points given when enemy dies
func die():
	queue_free()
	killed.emit(points)

# Damage taken
func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

# collision detection between player and enemy
func _on_body_entered(body):
	if body is Player:
		body.take_hit()
		die()
