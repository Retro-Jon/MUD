extends VBoxContainer

func _ready():
	_update_list()
	pass

func _update_list():
	$Players.clear()
	$MOBS.clear()
	
	var players = get_tree().current_scene.get_node("Players")
	var MOBS = get_tree().current_scene.get_node("MOBS")
	
	for player in players.get_children():
		$Players.add_item(player.NAME)
	
	for MOB in MOBS.get_children():
		$MOBS.add_item(MOB.name)
	pass
