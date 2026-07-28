extends Node

@export var mob_scene: PackedScene
@export var deathwall_scene: PackedScene
var score
var boost = 0
signal downstart
signal increase_downstart
signal immobolize
var lives
signal lose_life
signal lose_life_2
signal finish
signal deathwallshow
signal freed
signal gameover
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lives = 2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()
	$Player/CollisionShape2D.set_deferred("disabled", true)
	boost = 0
	
	
func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_floor(10)
	$HUD.show_message("Get Ready")
	get_tree().call_group("mobs", "queue_free")
	$Music.play()
	immobolize.emit()
	lives = 2
	


func _on_mob_timer_timeout() -> void:
	# Create a new instance of the Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2(randf_range(160.0-boost, 215.0+boost), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Spawn the mob by adding it to the Main scene.
	add_child(mob)



	


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	downstart.emit()
	freed.emit()


func _on_hud_reset_floor(floor_number) -> void:
	$MobTimer.stop()
	get_tree().call_group("mobs", "queue_free")
	increase_downstart.emit()
	downstart.emit()
	$MobTimer.start()
	$Player.start($StartPosition.position)
	boost += 3
	if floor_number <= 0:
		finish.emit()
		get_tree().call_group("mobs", "queue_free")
		$MobTimer.stop()
	elif floor_number == 5:
		deathwallshow.emit()
		boost += 5
	elif floor_number == 1:
		boost += 10
		
		


func _on_player_hit() -> void:
	if lives > 1:
		lose_life.emit()
		lives -= 1
		$MobTimer.stop()
		get_tree().call_group("mobs", "queue_free")
		downstart.emit()
		$MobTimer.start()
		$Player.start($StartPosition.position)
	elif lives > 0:
		lose_life_2.emit()
		lives -= 1
		$MobTimer.stop()
		get_tree().call_group("mobs", "queue_free")
		downstart.emit()
		$MobTimer.start()
		$Player.start($StartPosition.position)
	elif lives <= 0:
		game_over()
		gameover.emit()
		
