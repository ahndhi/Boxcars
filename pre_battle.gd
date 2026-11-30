extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func show_stats(onBoard,toWin):
	$".".visible = true
	$descLabel.text = str(onBoard) + " to get on the board\n" + str(toWin) + " to win"



func _on_cont_button_pressed() -> void:
	$".".visible = false
