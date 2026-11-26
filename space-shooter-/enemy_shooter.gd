class_name enemy_shooter extends Enemy

var enemy_laser = preload("res://Scenes/enemy_laser.tscn")
var shoot_cd: bool = false
signal laser_shot(enemy_laser, location)
@onready var marker_2d: Marker2D = $Marker2D
var rate_of_fire = 2.5

# enemy laser shooting
func shoot():
	laser_shot.emit(enemy_laser, marker_2d.global_position)
func _process(_delta):
	if !shoot_cd:
		shoot_cd = true
		shoot()
		await get_tree().create_timer(rate_of_fire).timeout
		shoot_cd = false
func _on_body_entered(body):
	if body is Player:
		body.take_hit()
		die()
