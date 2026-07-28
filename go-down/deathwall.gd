extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide() # Replace with function body.
	$CollisionShape2D.set_deferred('disabled', true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_main_deathwallshow() -> void:
	show()
	$CollisionShape2D.set_deferred('disabled', false)


func _on_main_gameover() -> void:
	hide()
	$CollisionShape2D.set_deferred('disabled', true)


func _on_main_finish() -> void:
	hide()
	$CollisionShape2D.set_deferred('disabled', true)
