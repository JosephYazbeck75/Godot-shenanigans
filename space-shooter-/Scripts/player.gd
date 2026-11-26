class_name Player extends CharacterBody2D

@export var speed = 300
var vel := Vector2(0,0)
var shoot_cd: bool = false
signal laser_shot(laser_scene, location)
signal lives_changed(new_lives: int)
signal game_over
signal killed
var laser_scene = preload("res://Scenes/laser.tscn")
@onready var muzzle: Marker2D = $muzzle
@onready var AnimatedSprite := $AnimatedSprite2D
@export var rate_of_fire = 0.25
@export var lives_limit := 3
@export var invincibility_time := 2.0
@export var respawn_position := position
var lives: int
var invincible := false


func _process(_delta):
	if vel.x <0:
		AnimatedSprite.play("Left")
	elif vel.x > 0:
		AnimatedSprite.play("Right")
	else:
		AnimatedSprite.play("Straight")

	if Input.is_action_pressed("shoot"):
		if !shoot_cd:
			shoot_cd = true
			shoot()
			await get_tree().create_timer(rate_of_fire).timeout
			shoot_cd = false
			

func _physics_process(_delta):
	var direction = Vector2(Input.get_axis("move left", "move right"), Input.get_axis("move up", "move down"))

	velocity = direction * speed
	move_and_slide()
	
	global_position = global_position.clamp(Vector2.ZERO, get_viewport_rect().size)

func shoot():
	laser_shot.emit(laser_scene, muzzle.global_position)
func _ready()-> void:
	respawn_position = global_position
	lives = lives_limit
	lives_changed.emit(lives)
func take_hit() -> void:
	if invincible:
		return
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0:
		game_over.emit()
		queue_free()
		return
	_respawn()

func _respawn() -> void:
	global_position = position
	velocity = Vector2.ZERO
	invincible = true
	var tween := create_tween().set_loops(int(invincibility_time / 0.2))
	tween.tween_property(AnimatedSprite, "modulate:a", 0.3, 0.1)
	tween.tween_property(AnimatedSprite, "modulate:a", 1.0, 0.1)

	await get_tree().create_timer(invincibility_time).timeout
	AnimatedSprite.modulate.a = 1.0
	invincible = false

func die():
	killed.emit()
	queue_free()
