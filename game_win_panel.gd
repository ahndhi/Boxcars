extends Control
signal newGameFromWin()
signal quitGameFromWin()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_new_game_button_pressed() -> void:
	newGameFromWin.emit(true)


func _on_quit_button_pressed() -> void:
	quitGameFromWin.emit()


func winner(score : int):
	$".".visible = true
	$ScoreLabel.text = str(score)
