extends Node

var score = 0

func _ready() -> void:
	new_game()

func gameover():
	$butterfly.hide()
	$butterfly2.hide()
	$butterfly3.hide()
	$GameOver.show()
	$ScoreTimer.stop()
	$scoreLabel.Update_score(0)
	
func new_game():
	$player.start($playerStartPosition.position)
	$butterfly.show()
	$butterfly2.show()
	$butterfly3.show()
	$GameOver.hide()
	score = 0
	$ScoreTimer.start()

func _on_start_timer_timeout() -> void:
	new_game()

func _on_score_timer_timeout() -> void:
	score += 1
	$scoreLabel.Update_score(score) # Replace with function body.


func _on_player_hit() -> void:
	gameover()
	$startTimer.start()
	
	
