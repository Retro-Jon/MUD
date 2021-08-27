extends VBoxContainer

signal Player_Targeted
signal MOB_Targeted

func _ready():
	_update_list()
	$Players.connect("item_selected", self, "_target_player")
	$MOBS.connect("item_selected", self, "_target_MOB")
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

func _target_player(index):
	emit_signal("Player_Targeted", $Players.get_item_text(index))
	pass

func _target_MOB(index):
	emit_signal("MOB_Targeted", $MOBS.get_item_text(index))
	pass
