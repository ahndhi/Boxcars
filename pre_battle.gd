extends Control
var PLACES : Array = [
	"Rat Holler",
	"Behind Lumple Liquors",
	"The Alley Behind Third",
	"ENBY Skunk Ape Depot",
	"Komissar Karl's Krazy Carnival",
	"Jenny Haniver Cannery",
	"Pete's Beets",
	"Outside the Pink",
	"Municipal Recreation Zone #2",
	"Uncle Pocano and His Noodle Wagon",
	"Spebble's at Exit 82",
	"Under Myrtle St. Bridge",
	"First Baptist Playground, around Midnight",
	"The Woods Behind Belk's",
	"Pankkake Palace",
	"Toby's Iowa-style Pizza's Dumpster",
	"Thunderbird Inn, Room #185",
	"Sloppy Floyd State Park"
]
var ratHollerPIC = preload("res://art/locations/ratholler.png")
var liquorStorePIC = preload("res://art/locations/liquorstore.png")
var alleyPIC = preload("res://art/locations/alley.png")
var enbyPIC = preload("res://art/locations/enbyskunkape.png")
var carnivalPIC = preload("res://art/locations/carnival.png")
var canneryPIC = preload("res://art/locations/cannery.png")
var beetsPIC = preload("res://art/locations/beets.png")
var thePinkPIC = preload("res://art/locations/thepink.png")
var municipalPIC = preload("res://art/locations/municipalpark.png")
var jamBandPIC = preload("res://art/locations/jamband.png")
var truckStopPIC = preload("res://art/locations/truckstop.png")
var underABridgePIC = preload("res://art/locations/underabridge.png")
var playgroundPIC = preload("res://art/locations/playground.png")
var belkWoodsPIC = preload("res://art/locations/belkwoods.png")
var dinerPIC = preload("res://art/locations/diner.png")
var dumpsterPIC = preload("res://art/locations/dumpster.png")
var thunderbirdPIC = preload("res://art/locations/thunderbird.png")
var sloppyFloydPIC = preload("res://art/locations/sloppyfloyd.png")

var usePlaces : Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	usePlaces = PLACES.duplicate()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func show_stats(onBoard,toWin):
	$".".visible = true
	var thisPlace = usePlaces.pick_random()
	usePlaces.erase(thisPlace)
	if thisPlace == "Rat Holler":
		$TextureRect.texture = ratHollerPIC
	if thisPlace == "Behind Lumple Liquors":
		$TextureRect.texture = liquorStorePIC
	if thisPlace == "The Alley Behind Third":
		$TextureRect.texture = alleyPIC
	if thisPlace == "ENBY Skunk Ape Depot":
		$TextureRect.texture = enbyPIC
	if thisPlace == "Komissar Karl's Krazy Carnival":
		$TextureRect.texture = carnivalPIC
	if thisPlace == "Jenny Haniver Cannery":
		$TextureRect.texture = canneryPIC
	if thisPlace == "Pete's Beets":
		$TextureRect.texture = beetsPIC
	if thisPlace == "Outside the Pink":
		$TextureRect.texture = thePinkPIC
	if thisPlace == "Municipal Recreation Zone #2":
		$TextureRect.texture = municipalPIC
	if thisPlace == "Uncle Pocano and His Noodle Wagon":
		$TextureRect.texture = jamBandPIC
	if thisPlace == "Spebble's at Exit 82":
		$TextureRect.texture = truckStopPIC
	if thisPlace == "Under Myrtle St. Bridge":
		$TextureRect.texture = underABridgePIC
	if thisPlace == "First Baptist Playground, around Midnight":
		$TextureRect.texture = playgroundPIC
	if thisPlace == "The Woods Behind Belk's":
		$TextureRect.texture = belkWoodsPIC
	if thisPlace == "Pankkake Palace":
		$TextureRect.texture = dinerPIC
	if thisPlace == "Toby's Iowa-style Pizza's Dumpster":
		$TextureRect.texture = dumpsterPIC
	if thisPlace == "Thunderbird Inn, Room #185":
		$TextureRect.texture = thunderbirdPIC
	if thisPlace == "Sloppy Floyd State Park":
		$TextureRect.texture = sloppyFloydPIC
	$titleLabel.text = thisPlace
	$descLabel.text = str(onBoard) + " to get on the board\n" + str(toWin) + " to win"



func _on_cont_button_pressed() -> void:
	$".".visible = false

func reset_PreBattle():
	usePlaces = PLACES.duplicate()
