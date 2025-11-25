class_name Player extends CharacterBody2D

@export var speed = 300
var shoot_cd: bool = false
signal laser_shot(laser_scene, location)
var laser_scene = preload("res://Scenes/laser.tscn")
@onready var muzzle: Marker2D = $muzzle
@export var rate_of_fire = 0.25
signal killed

# Player shooting
func _process(_delta):
	if Input.is_action_pressed("shoot"):
		if !shoot_cd:
			shoot_cd = true
			shoot()
			await get_tree().create_timer(rate_of_fire).timeout
			shoot_cd = false
			
# Player movement
func _physics_process(_delta):
	var direction = Vector2(Input.get_axis("move left", "move right"), Input.get_axis("move up", "move down"))

	velocity = direction * speed
	move_and_slide()
	
	global_position = global_position.clamp(Vector2.ZERO, get_viewport_rect().size)

func shoot():
	laser_shot.emit(laser_scene, muzzle.global_position)
# Player death
func die():
	killed.emit()
	queue_free()
