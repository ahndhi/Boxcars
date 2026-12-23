extends Control
signal start_game(fresh)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	prep_startMenu()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func prep_startMenu():
	for i in 6:
		var thisDice : Node = get_node("Dice" + str(i+1))
		thisDice.faces = [1,2,3,4,5,6]
		thisDice.value = randi_range(1,6)
		if i == 0:
			thisDice.position = Vector2(88,330)
			thisDice.change_number(6)
		if i == 1:
			thisDice.position = Vector2(163,450)
			thisDice.change_number(3)
		if i == 2:
			thisDice.position = Vector2(238,330)
			thisDice.change_number(5)
		if i == 3:
			thisDice.position = Vector2(313,450)
			thisDice.change_number(2)
		if i == 4:
			thisDice.position = Vector2(388,330)
			thisDice.change_number(4)
		if i == 5:
			thisDice.position = Vector2(238,570)
			thisDice.change_number(1)

func dice_dropped(emitter):
	var dice = emitter.get_parent()
	dice.roll()


func _on_new_game_button_pressed() -> void:
	prep_startMenu()
	$".".visible = false
	start_game.emit(true)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
