extends Control
var locations : Array = []
signal location_update(newLocation : int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	draw_locations()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func draw_locations(locales = locations):
	for i in 17:
		var curLoc = get_node("TravelLocation" + str(i + 1))
		curLoc.visible = false
	for local in locales:
		var curLoc = get_node("TravelLocation" + str(local))
		curLoc.visible = true

#change location

func player_choice(where : int):
	if locations.has(where) == false:
		locations.append(where)
	$Pathing.show_choices(where)
	var tempLocs : Array = locations.duplicate()
	if where == 1:
		$TravelLocation1.complete()
		tempLocs.append_array([2,3])
	if where == 2:
		$TravelLocation2.complete()
		tempLocs.append_array([4])
	if where == 3:
		$TravelLocation3.complete()
		tempLocs.append_array([5])
	if where == 4:
		$TravelLocation4.complete()
		tempLocs.append_array([7,8])
	if where == 5:
		$TravelLocation5.complete()
		tempLocs.append_array([6,7])
	if where == 6:
		$TravelLocation6.complete()
		tempLocs.append_array([9])
	if where == 7:
		$TravelLocation7.complete()
		tempLocs.append_array([10])
	if where == 8:
		$TravelLocation8.complete()
		tempLocs.append_array([11])
	if where == 9:
		$TravelLocation9.complete()
		tempLocs.append_array([12])
	if where == 10:
		$TravelLocation10.complete()
		tempLocs.append_array([12,13,14])
	if where == 11:
		$TravelLocation11.complete()
		tempLocs.append_array([14])
	if where == 12:
		$TravelLocation12.complete()
		tempLocs.append_array([15])
	if where == 13:
		$TravelLocation13.complete()
		tempLocs.append_array([15,16])
	if where == 14:
		$TravelLocation14.complete()
		tempLocs.append_array([16])
	if where == 15:
		$TravelLocation15.complete()
		tempLocs.append_array([17])
	if where == 16:
		$TravelLocation16.complete()
		tempLocs.append_array([17])
	draw_locations(tempLocs)


func travel_button_pressed(emitter):
	var locale = int(emitter.name.right(-14))
	if locations.has(locale) == false:
		var curLoc : int = locations.max()
		locations.append(locale)
		location_update.emit(locale)
		draw_locations()
		if locale == 2:
			$Pathing.update_paths(2)
		if locale == 3:
			$Pathing.update_paths(1)
		if locale == 4:
			$Pathing.update_paths(4)
		if locale == 5:
			$Pathing.update_paths(3)
		if locale == 6:
			$Pathing.update_paths(5)
		if locale == 7 and curLoc == 5:
			$Pathing.update_paths(6)
		if locale == 7 and curLoc == 4:
			$Pathing.update_paths(7)
		if locale == 8:
			$Pathing.update_paths(8)
		if locale == 9:
			$Pathing.update_paths(9)
		if locale == 10:
			$Pathing.update_paths(10)
		if locale == 11:
			$Pathing.update_paths(11)
		if locale == 12 and curLoc == 9:
			$Pathing.update_paths(12)
		if locale == 12 and curLoc == 10:
			$Pathing.update_paths(13)
		if locale == 13:
			$Pathing.update_paths(14)
		if locale == 14 and curLoc == 10:
			$Pathing.update_paths(15)
		if locale == 14 and curLoc == 11:
			$Pathing.update_paths(16)
		if locale == 15 and curLoc == 12:
			$Pathing.update_paths(17)
		if locale == 15 and curLoc == 13:
			$Pathing.update_paths(18)
		if locale == 16 and curLoc == 13:
			$Pathing.update_paths(19)
		if locale == 16 and curLoc == 14:
			$Pathing.update_paths(20)
		if locale == 17 and curLoc == 15:
			$Pathing.update_paths(21)
		if locale == 17 and curLoc == 16:
			$Pathing.update_paths(22)

func clean_map():
	for i in 17:
		var curLoc = get_node("TravelLocation" + str(i + 1))
		curLoc.uncomplete()
	locations = []
	$Pathing.visiblePaths = []
	$Pathing.update_paths()
