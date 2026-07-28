extends Area2D

signal down_floor
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	$CollisionShape2D.set_deferred("disabled", true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$AnimatedSprite2D.play()
	


func _on_hud_down_arrow_show() -> void:
	show() # Replace with function body.
	$CollisionShape2D.set_deferred("disabled", false)
	


func _on_hud_start_game() -> void:
	hide() # Replace with function body.
	$CollisionShape2D.set_deferred("disabled", true)
	


func _on_area_entered(area: Area2D) -> void:
	hide()
	down_floor.emit()
	$CollisionShape2D.set_deferred("disabled", true)
	
