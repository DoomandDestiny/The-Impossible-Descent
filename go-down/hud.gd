extends CanvasLayer

signal start_game
signal down_arrow_show
signal reset_floor
signal reset_game

var floor
var lives
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	floor = 10
	$ScoreLabel.hide()
	$DownTimer.wait_time = 10.0
	$DownLabel.hide()
	$HBoxContainer.hide()

	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$DownLabel.text = str(snapped($DownTimer.time_left, 0.1))

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func show_game_over():
	$DownTimer.wait_time = 10.0
	$DownLabel.hide()
	show_message("Game Over")
	# Wait until the MessageTimer has counted down.
	await $MessageTimer.timeout
	$HBoxContainer.hide()
	

	$Message.text = "Go Down..."
	$Message.show()
	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	
func update_floor(new_floor):
	floor = new_floor
	$ScoreLabel.text = 'floor' + str(floor)


func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()
	$ScoreLabel.show()
	$DownLabel.show()
	$DownTimer.start()
	$DownTimer.stop()
	$HBoxContainer.show()
	$HBoxContainer/Life1.show()
	$HBoxContainer/Life2.show()



func _on_message_timer_timeout() -> void:
	$Message.hide()
	$HBoxContainer.show()
	


func _on_main_downstart() -> void:
	$DownTimer.start()


func _on_down_timer_timeout() -> void:
	down_arrow_show.emit()


func _on_down_arrow_down_floor() -> void:
	floor -= 1
	$ScoreLabel.text = 'floor' + str(floor)
	if floor == 5:
		reset_floor.emit(5)
		$DownTimer.wait_time += 2
	elif floor == 0:
		reset_floor.emit(1)
		$DownTimer.wait_time += 5
	elif floor > 0:
		reset_floor.emit(2)
	elif floor < 0:
		reset_floor.emit(0)
	


func _on_main_increase_downstart() -> void:
	$DownTimer.wait_time += 1


func _on_main_lose_life() -> void:
	$HBoxContainer/Life1.hide()


func _on_main_lose_life_2() -> void:
	$HBoxContainer/Life2.hide()


func _on_main_finish() -> void:
	show_message("You Win!")
	reset_game.emit()
	$HBoxContainer.hide()
	$DownLabel.hide()
	$DownTimer.wait_time = 10.0
	await $MessageTimer.timeout
	$Message.text = "Go Down..."
	$Message.show()
	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
