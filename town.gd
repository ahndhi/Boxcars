extends Control

signal go_to_battle(level : int)
signal go_to_store(emitterName)
signal continue_to_map()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func prepare_town(town : int):
	$continueButton.visible = false
	clear_towns()
	if town == 2:
		$bathburg.visible = true
	if town == 3:
		$jopronis.visible = true
	if town == 4:
		$sportsylvania.visible = true
	if town == 5:
		$greeb.visible = true
	if town == 6:
		$tartansburg.visible = true
	if town == 7:
		$marbul.visible = true
	if town == 8:
		$splem.visible = true
	if town == 9:
		$fourtsyltonia.visible = true
	if town == 10:
		$furpin.visible = true
	if town == 11:
		$speddy.visible = true
	if town == 12:
		$ourvette.visible = true
	if town == 13:
		$burgle.visible = true
	if town == 14:
		$indigit.visible = true
	if town == 15:
		$kevvers.visible = true
	if town == 16:
		$yubble.visible = true
	if town == 17:
		$premature.visible = true

func store_chosen(emitter):
	emitter = get_node(emitter)
	emitter.use_parent_material = true
	#emitter.disconnect("pressed",store_chosen)
	go_to_store.emit(emitter.name)

func battle_chosen(emitter):
	emitter = get_node(emitter)
	emitter.use_parent_material = true
	emitter.disconnect("pressed",battle_chosen)
	if emitter == $bathburg/bathburgBattle1:
		$continueButton.visible = true
		go_to_battle.emit(1)
	if emitter == $jopronis/jopronisBattle1:
		$continueButton.visible = true
		go_to_battle.emit(1)
	if emitter == $sportsylvania/sportsylvaniaBattle1:
		$continueButton.visible = true
		go_to_battle.emit(2)
	if emitter == $greeb/greebBattle1:
		$continueButton.visible = true
		go_to_battle.emit(2)
	if emitter == $tartansburg/tartansburgBattle1:
		$continueButton.visible = true
		go_to_battle.emit(3)
	if emitter == $marbul/marbulBattle1:
		$continueButton.visible = true
		go_to_battle.emit(3)
	if emitter == $splem/splemBattle1:
		$continueButton.visible = true
		go_to_battle.emit(3)
	if emitter == $fourtsyltonia/fourtsyltoniaBattle1:
		go_to_battle.emit(4)
	if emitter == $fourtsyltonia/fourtsyltoniaBattle2:
		$continueButton.visible = true
		go_to_battle.emit(4)
	if emitter == $furpin/furpinBattle1:
		go_to_battle.emit(4)
	if emitter == $furpin/furpinBattle2:
		$continueButton.visible = true
		go_to_battle.emit(4)
	if emitter == $speddy/speddyBattle1:
		go_to_battle.emit(4)
	if emitter == $speddy/speddyBattle2:
		$continueButton.visible = true
		go_to_battle.emit(4)
	if emitter == $ourvette/ourvetteBattle1:
		go_to_battle.emit(5)
	if emitter == $ourvette/ourvetteBattle2:
		$continueButton.visible = true
		go_to_battle.emit(5)
	if emitter == $burgle/burgleBattle1:
		go_to_battle.emit(5)
	if emitter == $burgle/burgleBattle2:
		$continueButton.visible = true
		go_to_battle.emit(5)
	if emitter == $indigit/indigitBattle1:
		go_to_battle.emit(5)
	if emitter == $indigit/indigitBattle2:
		$continueButton.visible = true
		go_to_battle.emit(5)
	if emitter == $kevvers/kevversBattle1:
		$continueButton.visible = true
		go_to_battle.emit(6)
	if emitter == $yubble/yubbleBattle1:
		$continueButton.visible = true
		go_to_battle.emit(6)
	if emitter == $premature/prematureBattle1:
		$continueButton.visible = true
		go_to_battle.emit(7)
		

func clear_towns():
	$bathburg.visible = false
	$jopronis.visible = false
	$sportsylvania.visible = false
	$greeb.visible = false
	$tartansburg.visible = false
	$marbul.visible = false
	$splem.visible = false
	$fourtsyltonia.visible = false
	$furpin.visible = false
	$speddy.visible = false
	$ourvette.visible = false
	$burgle.visible = false
	$indigit.visible = false
	$kevvers.visible = false
	$yubble.visible = false
	$premature.visible = false


func _on_continue_button_pressed() -> void:
	continue_to_map.emit()

func resetTowns():
	if $bathburg/bathburgStore1.is_connected("pressed",store_chosen) == false:
		$bathburg/bathburgStore1.connect("pressed",store_chosen.bind("bathburg/bathburgStore1"))
	if $bathburg/bathburgBattle1.is_connected("pressed",battle_chosen) == false:
		$bathburg/bathburgBattle1.connect("pressed",battle_chosen.bind("bathburg/bathburgBattle1"))
	if $jopronis/jopronisStore1.is_connected("pressed",store_chosen) == false:
		$jopronis/jopronisStore1.connect("pressed",store_chosen.bind("jopronis/jopronisStore1"))
	if $jopronis/jopronisBattle1.is_connected("pressed",battle_chosen) == false:
		$jopronis/jopronisBattle1.connect("pressed",battle_chosen.bind("jopronis/jopronisBattle1"))
	if $sportsylvania/sportsylvaniaStore1.is_connected("pressed",store_chosen) == false:
		$sportsylvania/sportsylvaniaStore1.connect("pressed",store_chosen.bind("sportsylvania/sportsylvaniaStore1"))
	if $sportsylvania/sportsylvaniaStore2.is_connected("pressed",store_chosen) == false:
		$sportsylvania/sportsylvaniaStore2.connect("pressed",store_chosen.bind("sportsylvania/sportsylvaniaStore2"))
	if $sportsylvania/sportsylvaniaBattle1.is_connected("pressed",battle_chosen) == false:
		$sportsylvania/sportsylvaniaBattle1.connect("pressed",battle_chosen.bind("sportsylvania/sportsylvaniaBattle1"))
	if $greeb/greebStore1.is_connected("pressed",store_chosen) == false:
		$greeb/greebStore1.connect("pressed",store_chosen.bind("greeb/greebStore1"))
	if $greeb/greebStore2.is_connected("pressed",store_chosen) == false:
		$greeb/greebStore2.connect("pressed",store_chosen.bind("greeb/greebStore2"))
	if $greeb/greebBattle1.is_connected("pressed",battle_chosen) == false:
		$greeb/greebBattle1.connect("pressed",battle_chosen.bind("greeb/greebBattle1"))
	if $tartansburg/tartansburgStore1.is_connected("pressed",store_chosen) == false:
		$tartansburg/tartansburgStore1.connect("pressed",store_chosen.bind("tartansburg/tartansburgStore1"))
	if $tartansburg/tartansburgBattle1.is_connected("pressed",battle_chosen) == false:
		$tartansburg/tartansburgBattle1.connect("pressed",battle_chosen.bind("tartansburg/tartansburgBattle1"))
	if $marbul/marbulStore1.is_connected("pressed",store_chosen) == false:
		$marbul/marbulStore1.connect("pressed",store_chosen.bind("marbul/marbulStore1"))
	if $marbul/marbulBattle1.is_connected("pressed",battle_chosen) == false:
		$marbul/marbulBattle1.connect("pressed",battle_chosen.bind("marbul/marbulBattle1"))
	if $splem/splemStore1.is_connected("pressed",store_chosen) == false:
		$splem/splemStore1.connect("pressed",store_chosen.bind("splem/splemStore1"))
	if $splem/splemBattle1.is_connected("pressed",battle_chosen) == false:
		$splem/splemBattle1.connect("pressed",battle_chosen.bind("splem/splemBattle1"))
	if $fourtsyltonia/fourtsyltoniaStore1.is_connected("pressed",store_chosen) == false:
		$fourtsyltonia/fourtsyltoniaStore1.connect("pressed",store_chosen.bind("fourtsyltonia/fourtsyltoniaStore1"))
	if $fourtsyltonia/fourtsyltoniaStore2.is_connected("pressed",store_chosen) == false:
		$fourtsyltonia/fourtsyltoniaStore2.connect("pressed",store_chosen.bind("fourtsyltonia/fourtsyltoniaStore2"))
	if $fourtsyltonia/fourtsyltoniaBattle1.is_connected("pressed",battle_chosen) == false:
		$fourtsyltonia/fourtsyltoniaBattle1.connect("pressed",battle_chosen.bind("fourtsyltonia/fourtsyltoniaBattle1"))
	if $fourtsyltonia/fourtsyltoniaBattle2.is_connected("pressed",battle_chosen) == false:
		$fourtsyltonia/fourtsyltoniaBattle2.connect("pressed",battle_chosen.bind("fourtsyltonia/fourtsyltoniaBattle2"))
	if $furpin/furpinStore1.is_connected("pressed",store_chosen) == false:
		$furpin/furpinStore1.connect("pressed",store_chosen.bind("furpin/furpinStore1"))
	if $furpin/furpinStore2.is_connected("pressed",store_chosen) == false:
		$furpin/furpinStore2.connect("pressed",store_chosen.bind("furpin/furpinStore2"))
	if $furpin/furpinBattle1.is_connected("pressed",battle_chosen) == false:
		$furpin/furpinBattle1.connect("pressed",battle_chosen.bind("furpin/furpinBattle1"))
	if $furpin/furpinBattle2.is_connected("pressed",battle_chosen) == false:
		$furpin/furpinBattle2.connect("pressed",battle_chosen.bind("furpin/furpinBattle2"))
	if $speddy/speddyStore1.is_connected("pressed",store_chosen) == false:
		$speddy/speddyStore1.connect("pressed",store_chosen.bind("speddy/speddyStore1"))
	if $speddy/speddyStore2.is_connected("pressed",store_chosen) == false:
		$speddy/speddyStore2.connect("pressed",store_chosen.bind("speddy/speddyStore2"))
	if $speddy/speddyBattle1.is_connected("pressed",battle_chosen) == false:
		$speddy/speddyBattle1.connect("pressed",battle_chosen.bind("speddy/speddyBattle1"))
	if $speddy/speddyBattle2.is_connected("pressed",battle_chosen) == false:
		$speddy/speddyBattle2.connect("pressed",battle_chosen.bind("speddy/speddyBattle2"))
	if $ourvette/ourvetteStore1.is_connected("pressed",store_chosen) == false:
		$ourvette/ourvetteStore1.connect("pressed",store_chosen.bind("ourvette/ourvetteStore1"))
	if $ourvette/ourvetteStore2.is_connected("pressed",store_chosen) == false:
		$ourvette/ourvetteStore2.connect("pressed",store_chosen.bind("ourvette/ourvetteStore2"))
	if $ourvette/ourvetteBattle1.is_connected("pressed",battle_chosen) == false:
		$ourvette/ourvetteBattle1.connect("pressed",battle_chosen.bind("ourvette/ourvetteBattle1"))
	if $ourvette/ourvetteBattle2.is_connected("pressed",battle_chosen) == false:
		$ourvette/ourvetteBattle2.connect("pressed",battle_chosen.bind("ourvette/ourvetteBattle2"))
	if $burgle/burgleStore1.is_connected("pressed",store_chosen) == false:
		$burgle/burgleStore1.connect("pressed",store_chosen.bind("burgle/burgleStore1"))
	if $burgle/burgleStore2.is_connected("pressed",store_chosen) == false:
		$burgle/burgleStore2.connect("pressed",store_chosen.bind("burgle/burgleStore2"))
	if $burgle/burgleBattle1.is_connected("pressed",battle_chosen) == false:
		$burgle/burgleBattle1.connect("pressed",battle_chosen.bind("burgle/burgleBattle1"))
	if $burgle/burgleBattle2.is_connected("pressed",battle_chosen) == false:
		$burgle/burgleBattle2.connect("pressed",battle_chosen.bind("burgle/burgleBattle2"))
	if $indigit/indigitStore1.is_connected("pressed",store_chosen) == false:
		$indigit/indigitStore1.connect("pressed",store_chosen.bind("indigit/indigitStore1"))
	if $indigit/indigitStore2.is_connected("pressed",store_chosen) == false:
		$indigit/indigitStore2.connect("pressed",store_chosen.bind("indigit/indigitStore2"))
	if $indigit/indigitBattle1.is_connected("pressed",battle_chosen) == false:
		$indigit/indigitBattle1.connect("pressed",battle_chosen.bind("indigit/indigitBattle1"))
	if $indigit/indigitBattle2.is_connected("pressed",battle_chosen) == false:
		$indigit/indigitBattle2.connect("pressed",battle_chosen.bind("indigit/indigitBattle2"))
	if $kevvers/kevversStore1.is_connected("pressed",store_chosen) == false:
		$kevvers/kevversStore1.connect("pressed",store_chosen.bind("kevvers/kevversStore1"))
	if $kevvers/kevversStore2.is_connected("pressed",store_chosen) == false:
		$kevvers/kevversStore2.connect("pressed",store_chosen.bind("kevvers/kevversStore2"))
	if $kevvers/kevversStore3.is_connected("pressed",store_chosen) == false:
		$kevvers/kevversStore3.connect("pressed",store_chosen.bind("kevvers/kevversStore3"))
	if $kevvers/kevversBattle1.is_connected("pressed",battle_chosen) == false:
		$kevvers/kevversBattle1.connect("pressed",battle_chosen.bind("kevvers/kevversBattle1"))
	if $yubble/yubbleStore1.is_connected("pressed",store_chosen) == false:
		$yubble/yubbleStore1.connect("pressed",store_chosen.bind("yubble/yubbleStore1"))
	if $yubble/yubbleStore2.is_connected("pressed",store_chosen) == false:
		$yubble/yubbleStore2.connect("pressed",store_chosen.bind("yubble/yubbleStore2"))
	if $yubble/yubbleStore3.is_connected("pressed",store_chosen) == false:
		$yubble/yubbleStore3.connect("pressed",store_chosen.bind("yubble/yubbleStore3"))
	if $yubble/yubbleBattle1.is_connected("pressed",battle_chosen) == false:
		$yubble/yubbleBattle1.connect("pressed",battle_chosen.bind("yubble/yubbleBattle1"))
	if $premature/prematureBattle1.is_connected("pressed",battle_chosen) == false:
		$premature/prematureBattle1.connect("pressed",battle_chosen.bind("premature/prematureBattle1"))
	$bathburg/bathburgStore1.use_parent_material = false
	$bathburg/bathburgBattle1.use_parent_material = false
	$jopronis/jopronisStore1.use_parent_material = false
	$jopronis/jopronisBattle1.use_parent_material = false
	$sportsylvania/sportsylvaniaStore1.use_parent_material = false
	$sportsylvania/sportsylvaniaStore2.use_parent_material = false
	$sportsylvania/sportsylvaniaBattle1.use_parent_material = false
	$greeb/greebStore1.use_parent_material = false
	$greeb/greebStore2.use_parent_material = false
	$greeb/greebBattle1.use_parent_material = false
	$tartansburg/tartansburgStore1.use_parent_material = false
	$tartansburg/tartansburgBattle1.use_parent_material = false
	$marbul/marbulStore1.use_parent_material = false
	$marbul/marbulBattle1.use_parent_material = false
	$splem/splemStore1.use_parent_material = false
	$splem/splemBattle1.use_parent_material = false
	$fourtsyltonia/fourtsyltoniaStore1.use_parent_material = false
	$fourtsyltonia/fourtsyltoniaStore2.use_parent_material = false
	$fourtsyltonia/fourtsyltoniaBattle1.use_parent_material = false
	$fourtsyltonia/fourtsyltoniaBattle2.use_parent_material = false
	$furpin/furpinStore1.use_parent_material = false
	$furpin/furpinStore2.use_parent_material = false
	$furpin/furpinBattle1.use_parent_material = false
	$furpin/furpinBattle2.use_parent_material = false
	$speddy/speddyStore1.use_parent_material = false
	$speddy/speddyStore2.use_parent_material = false
	$speddy/speddyBattle1.use_parent_material = false
	$speddy/speddyBattle2.use_parent_material = false
	$ourvette/ourvetteStore1.use_parent_material = false
	$ourvette/ourvetteStore2.use_parent_material = false
	$ourvette/ourvetteBattle1.use_parent_material = false
	$ourvette/ourvetteBattle2.use_parent_material = false
	$burgle/burgleStore1.use_parent_material = false
	$burgle/burgleStore2.use_parent_material = false
	$burgle/burgleBattle1.use_parent_material = false
	$burgle/burgleBattle2.use_parent_material = false
	$indigit/indigitStore1.use_parent_material = false
	$indigit/indigitStore2.use_parent_material = false
	$indigit/indigitBattle1.use_parent_material = false
	$indigit/indigitBattle2.use_parent_material = false
	$kevvers/kevversStore1.use_parent_material = false
	$kevvers/kevversStore2.use_parent_material = false
	$kevvers/kevversStore3.use_parent_material = false
	$kevvers/kevversBattle1.use_parent_material = false
	$yubble/yubbleStore1.use_parent_material = false
	$yubble/yubbleStore2.use_parent_material = false
	$yubble/yubbleStore3.use_parent_material = false
	$yubble/yubbleBattle1.use_parent_material = false
	$premature/prematureBattle1.use_parent_material = false
