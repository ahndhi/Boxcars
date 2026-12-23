extends Node
var dummy = 0

var playerLocation : int = 1
var storeItems : Dictionary = {}

var  TheDice : Array = [
	[1,2,3,4,5,6], #1,2,3,4,5,6
	[1,2,3,4,5,6],
	[1,2,3,4,5,6],
	[1,2,3,4,5,6],
	[1,2,3,4,5,6],
	[1,2,3,4,5,6]	
]
#var  TheDice : Array = [
	#[1,2,3,4,5,6], #1,2,3,4,5,6
	#[1,1,1,1,1,1],
	#[1,1,1,1,1,1],
	#[1,1,1,1,1,1],
	#[1,1,1,1,1,1],
	#[1,1,1,1,1,1]
#]

var TheWeights : Array = [
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0]),
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0]),
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0]),
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0]),
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0]),
	PackedFloat32Array([1.0,1.0,1.0,1.0,1.0,1.0])
]

var TheColors : Array = [
	Color(0.827, 0.165, 0.004, 1.0),
	Color(0.827, 0.165, 0.004, 1.0),
	Color(0.613, 0.111, 0.002, 1.0),
	Color(0.613, 0.111, 0.002, 1.0),
	Color(0.399, 0.058, 0.001, 1.0),
	Color(0.399, 0.058, 0.001, 1.0)
]

var allTheDice : Array = TheDice.duplicate(true)
var allTheWeights : Array = TheWeights.duplicate(true)
var allTheColors : Array = TheColors.duplicate(true)


var trueScore : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"main-slotstyle".prepare_dice(allTheDice,allTheWeights,allTheColors)
	$PreBattle.show_stats(100,500)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_mainslotstyle_request_dice() -> void:
	$"main-slotstyle".prepare_dice(allTheDice,allTheWeights,allTheColors)


func start_a_new_game(fresh : bool = false, onBoard : int = 100, winScore : int = 500):
	if fresh == true:
		allTheDice = TheDice.duplicate(true)
		allTheWeights = TheWeights.duplicate(true)
		allTheColors = TheColors.duplicate(true)
		trueScore = 0
		playerLocation = 1
		storeItems = {}
		$Travel.clean_map()
		$Town.resetTowns()
		$PreBattle.reset_PreBattle()
	$GameWinPanel.visible = false
	$FarkleMenu.visible = false
	$"main-slotstyle".score = 0
	$"main-slotstyle".totalScore = 0
	$"main-slotstyle".rolls = 3
	$"main-slotstyle".onBoard = onBoard
	$"main-slotstyle".winScore = winScore
	$"main-slotstyle/Label2".text = str($"main-slotstyle".score)
	$"main-slotstyle/TotalLabel".text = str($"main-slotstyle".totalScore)
	$"main-slotstyle/RollsLabel".text = str($"main-slotstyle".rolls)
	$"main-slotstyle".prepare_dice(allTheDice,allTheWeights,allTheColors)
	$"main-slotstyle/AddButton".disabled = true
	$"main-slotstyle/BankButton".disabled = true
	$"main-slotstyle/RollButton".disabled = false
	$PreBattle.show_stats(onBoard,winScore)
	get_tree().paused = false


func _on_farkle_menu_quit_game() -> void:
	get_tree().quit()


func _on_mainslotstyle_farkled() -> void:
	$FarkleMenu.visible = true


func _on_win_menu_win_continue() -> void:
	$WinMenu.visible = false
	if playerLocation == 1:
		$Travel.draw_locations()
		$Travel.player_choice(playerLocation)
		$Travel.visible = true
	elif playerLocation == 17:
		$GameWinPanel.winner(trueScore)
	else:
		$Town.visible = true



func _on_mainslotstyle_win_round(score, winScore) -> void:
	$WinMenu.visible = true
	$WinMenu/Label.text = str(score) + "/" + str(winScore)
	$WinMenu/Label2.text = str(score) + "-" + str(winScore) + "=" + str(score - winScore) + "\n" + str(trueScore) + "+" + str(score - winScore) + "=" + str(trueScore + (score - winScore))
	trueScore += (score - winScore)


func _on_store_store_continue() -> void:
	$store.visible = false
	$Town.visible = true


func _on_store_item_bought(value, storeID, itemID) -> void:
	trueScore = value
	if itemID > storeItems[storeID].size() - 1:
		itemID = storeItems[storeID].size() - 1
	storeItems[storeID].remove_at(itemID)
	
	#if move.has("ad")


func _on_travel_location_update(newLocation: int) -> void:
	playerLocation = newLocation
	$Travel.visible = false
	$Town.prepare_town(newLocation)
	$Town.visible = true
	#start_a_new_game()


func _on_town_continue_to_map() -> void:
	$Town.visible = false
	$Travel.draw_locations()
	$Travel.player_choice(playerLocation)
	$Travel.visible = true


func _on_town_go_to_store(emitter) -> void:
	if storeItems.has(emitter) == false:
		var itemChoices : Array
		if emitter == "bathburgStore1" or emitter == "jopronisStore1":
			itemChoices = [0,2,3,4]
		elif emitter == "sportsylvaniaStore1" or emitter == "greebStore1" or emitter == "sportsylvaniaStore2" or emitter == "greebStore2":
			itemChoices = [0,2,3,4,5,6]
		elif emitter == "tartansburgStore1" or emitter == "marbulStore1" or emitter == "splemStore1":
			itemChoices = [0,1,2,3,4,5,6]
		elif emitter == "fourtsyltoniaStore1" or emitter == "furpinStore1" or emitter == "speddyStore1" or emitter == "fourtsyltoniaStore2" or emitter == "furpinStore2" or emitter == "speddyStore2":
			itemChoices = [0,2,3,4,5,6,7,8]
		elif emitter == "ourvetteStore1" or emitter == "burgleStore1" or emitter == "indigitStore1" or emitter == "ourvetteStore2" or emitter == "burgleStore2" or emitter == "indigitStore2":
			itemChoices = [0,1,2,5,6,7,8,9,10]
		elif emitter == "kevversStore1" or emitter == "yubbleStore1" or emitter == "kevversStore2" or emitter == "yubbleStore2" or emitter == "kevversStore3" or emitter == "yubbleStore3":
			itemChoices = [0,1,2,7,8,9,10]
		else:
			itemChoices = [0,1,2,3,4,5,6,7,8,9,10]
		var item1 = itemChoices.pick_random()
		itemChoices.erase(item1)
		var item2 = itemChoices.pick_random()
		itemChoices.erase(item2)
		var item3 = itemChoices.pick_random()
		storeItems[emitter] = [item1,item2,item3]
	$Town.visible = false
	$store.visible = true
	$store.prepare_store(allTheDice,allTheWeights,allTheColors,trueScore,emitter,storeItems[emitter])


func _on_town_go_to_battle(level: int) -> void:
	$Town.visible = false
	var onBoard : int
	var winScore : int
	if level == 1:
		onBoard = 250
		winScore = 1000
	if level == 2:
		onBoard = 500
		winScore = 2000
	if level == 3:
		onBoard = 1000
		winScore = 5000
	if level == 4:
		onBoard = 1500
		winScore = 6000
	if level == 5:
		onBoard = 2000
		winScore = 8000
	if level == 6:
		onBoard = 3000
		winScore = 10000
	if level == 7:
		onBoard = 5000
		winScore = 20000
	if level >= 8:
		onBoard = 1000 * level
		winScore = 5000 * level
	start_a_new_game(false,onBoard,winScore)
