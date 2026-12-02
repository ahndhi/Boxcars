extends Control
var PLACES : Array = [
	"Rat Holler",
	"Behind Lumple Liquors",
	"The Alley\nBehind Third",
	"ENBY Skunk Ape\nFreight Depot",
	"Komissar Karl's\nKrazy Carnival",
	"Jenny Haniver Cannery",
	"Pete's Beets",
	"Outside the Pink",
	"Municipal Recreation Zone #2",
	"Uncle Pocano and\nHis Noodle Wagon",
	"Spebble's at Exit 82",
	"Under Myrtle St. Bridge",
	"First Baptist Play Place, after dark",
	"The Woods\nBehind Belk's",
	"Pankkake Palace",
	"Toby's Iowa-style Pizza's Dumpster",
	"Thunderbird Inn,\nRoom #185",
	"Sloppy Floyd\nState Park"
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

var placeDESC : Array = [
	"It smells like stale beer and rat shit. Allegedly, the first kids who squatted here found the former owner's corpse.\n",
	"No expired beer in this dumpster. Just a lot of empty minis.\n",
	"It's practically an entertainment district back here.\n",
	"The bulls here are blind, but the lake of whiskey is tapped at the source by VCs, and the lake of stew is just a swamp behind the slaughterhouse.\n",
	"Best be kareful! The rides are always shedding knuts.\n",
	"World's Finest Carp! Their patented canning slurry turns most of the bones to jelly!\n",
	"Are you dying, or have you just been eating beets?\n",
	"Lacey Bris goes on in 5.\n",
	"Manage your expectations, citizen.\n",
	"I seen 'em like 20 times this year, but \'08 was definitely the... Yo, you wanna suck off my tank, bro?\n",
	"Misty's been working the lot since \'72. She could be described as a \"crucial piece of transnational transportation infrastructre.\"\n",
	"The homebums on the western side figured out how to charge their phones from a streetlight, and they'd sooner die than let some east side fuck learn their secrets.\n",
	"Jesus isn't watching. Not because it's late, he just doesn't like Baptists.\n",
	"Truants and vagrants love it so! There's even a couch.\n",
	"Everything is greasy but also sticky. Don't ask for waffles unless you want to fist fight a 60-year-old waitress.\n",
	"It's kind of a like an open-face bologna sandwich with ketchup.\n",
	"AC don't work, and the health department says we can't let people in the pool no more.\n",
	"Stick around after dark to meet some nice young men!\n"
]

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
	var thisDesc = ""
	if thisPlace == "Rat Holler":
		$TextureRect.texture = ratHollerPIC
		thisDesc = placeDESC[0]
	if thisPlace == "Behind Lumple Liquors":
		thisDesc = placeDESC[1]
		$TextureRect.texture = liquorStorePIC
	if thisPlace == "The Alley\nBehind Third":
		thisDesc = placeDESC[2]
		$TextureRect.texture = alleyPIC
	if thisPlace == "ENBY Skunk Ape\nFreight Depot":
		thisDesc = placeDESC[3]
		$TextureRect.texture = enbyPIC
	if thisPlace == "Komissar Karl's\nKrazy Carnival":
		thisDesc = placeDESC[4]
		$TextureRect.texture = carnivalPIC
	if thisPlace == "Jenny Haniver Cannery":
		thisDesc = placeDESC[5]
		$TextureRect.texture = canneryPIC
	if thisPlace == "Pete's Beets":
		thisDesc = placeDESC[6]
		$TextureRect.texture = beetsPIC
	if thisPlace == "Outside the Pink":
		thisDesc = placeDESC[7]
		$TextureRect.texture = thePinkPIC
	if thisPlace == "Municipal Recreation Zone #2":
		thisDesc = placeDESC[8]
		$TextureRect.texture = municipalPIC
	if thisPlace == "Uncle Pocano and\nHis Noodle Wagon":
		thisDesc = placeDESC[9]
		$TextureRect.texture = jamBandPIC
	if thisPlace == "Spebble's at Exit 82":
		thisDesc = placeDESC[10]
		$TextureRect.texture = truckStopPIC
	if thisPlace == "Under Myrtle St. Bridge":
		thisDesc = placeDESC[11]
		$TextureRect.texture = underABridgePIC
	if thisPlace == "First Baptist Play Place, after dark":
		thisDesc = placeDESC[12]
		$TextureRect.texture = playgroundPIC
	if thisPlace == "The Woods\nBehind Belk's":
		thisDesc = placeDESC[13]
		$TextureRect.texture = belkWoodsPIC
	if thisPlace == "Pankkake Palace":
		thisDesc = placeDESC[14]
		$TextureRect.texture = dinerPIC
	if thisPlace == "Toby's Iowa-style Pizza's Dumpster":
		thisDesc = placeDESC[15]
		$TextureRect.texture = dumpsterPIC
	if thisPlace == "Thunderbird Inn,\nRoom #185":
		thisDesc = placeDESC[16]
		$TextureRect.texture = thunderbirdPIC
	if thisPlace == "Sloppy Floyd\nState Park":
		thisDesc = placeDESC[17]
		$TextureRect.texture = sloppyFloydPIC
	$titleLabel.text = thisPlace
	$descLabel.text = thisDesc + str(onBoard*10) + " to get on the board | " + str(toWin*100) + " to win"



func _on_cont_button_pressed() -> void:
	$".".visible = false

func reset_PreBattle():
	usePlaces = PLACES.duplicate()
