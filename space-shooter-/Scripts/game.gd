extends Node2D

var player = null
var score: int = 0:
	set (value):
		score = value
		hud.score =": " +  str(score)
var Highscore
var scrollspeed = 100
@onready var player_spawn_pos: Marker2D = $PlayerSpawnPos
@onready var laser_container: Node2D = $LaserContainer
@onready var enemy_container: Node2D = $EnemyContainer
@onready var powerup_container: Node2D = $PowerupContainer
@onready var timer: Timer = $TimerContainer/EnemySpawnTimer
@onready var enemy_tank_timer: Timer = $TimerContainer/EnemyTankTimer
@onready var obstacletimer: Timer = $TimerContainer/Obstacletimer
@onready var PowerupTimer: Timer = $TimerContainer/PowerupTimer
@export var enemy_scenes: Array[PackedScene] = []
@export var enemytank_scenes: Array[PackedScene] = []
@export var obstacles_scenes: Array[PackedScene] = []
@export var powerup_scenes: Array[PackedScene] = []
@onready var hud: Control = $UILayer/Hud
@onready var gos = $UILayer/GameOverScreen
@onready var pb = $ParallaxBackground
@onready var enemy_down = $SFX/EnemyDown
@onready var lose = $SFX/Lose
@onready var player_laser = $SFX/PlayerLaser
@onready var enemy_tank_container: Node2D = $EnemyTankContainer

# Saved highscore between sessions (saves through ending the program and restarting it)
func _ready():
	var save_file = FileAccess.open("user://save.data", FileAccess.READ)
	if save_file != null:
		Highscore  = save_file.get_32()
	else:
		Highscore = 0
		save_game()

	player = get_tree().get_first_node_in_group("player")
	assert(player != null)
	player.global_position = player_spawn_pos.global_position
	player.laser_shot.connect(_on_player_laser_shot)
	player.killed.connect(_on_player_killed)

func save_game():
	var save_file = FileAccess.open("user://save.data", FileAccess.WRITE)
	save_file.store_32(Highscore)

func _process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()

	if timer.wait_time > 0.5:
		timer.wait_time -= delta*0.05
	elif timer.wait_time < 0.5:
		timer.wait_time = 0.5

	pb.scroll_base_offset.y += delta * scrollspeed
	if pb.scroll_offset.y >= 960:
		pb.scroll_offset = 0

func _on_player_laser_shot(laser_scene, location):
	var laser = laser_scene.instantiate()
	laser.global_position = location
	laser_container.add_child(laser)
	player_laser.play()

func _on_enemy_tank_timer_timeout() -> void:
	var t = enemytank_scenes.pick_random().instantiate()
	t.global_position = Vector2(randf_range(50, 500),0)
	t.killed.connect(_on_enemy_killed)
	enemy_tank_container.add_child(t)

func _on_enemy_spawn_timer_timeout():
	var e = enemy_scenes.pick_random().instantiate()
	e.global_position = Vector2(randf_range(50, 500),0)
	e.killed.connect(_on_enemy_killed)
	if e is enemy_shooter:
		e.laser_shot.connect(_on_enemy_laser_shot)
	enemy_container.add_child(e)

func _on_obstacletimer_timeout() -> void:
	var o = obstacles_scenes.pick_random().instantiate()
	o.global_position = Vector2(randf_range(50, 500),0)
	enemy_container.add_child(o)

func _on_powerup_container_timeout() -> void:
	var p = powerup_container.pick_random().instantiate()
	p.global_position = Vector2(randf_range(50, 500),0)
	powerup_container.add_child(p)

func _on_enemy_laser_shot(enemy_laser, location):
	var laser = enemy_laser.instantiate()
	laser.global_position = location
	laser_container.add_child(laser)
	player_laser.play()

# Score added to the overrall score when the enemy is killed
func _on_enemy_killed(points):
	score += points
	if score > Highscore:
		Highscore = score
	enemy_down.play()

# Game sets the score of the current plaer and the highscore as soon as the player dies. ALso makes the playermodel disappear
func _on_player_killed():
	lose.play()
	gos.set_Highscore(Highscore)
	gos.set_score(score)
	save_game()
	await get_tree().create_timer(1.5).timeout
	gos.visible = true
