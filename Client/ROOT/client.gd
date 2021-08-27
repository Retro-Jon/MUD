extends Node

var player_file = preload("res://Entities/Player.tscn")

func _ready():
	global.network.create_client(global.IP, global.PORT)
	print("Cient created on PORT: ", global.PORT, " at IP: ", global.IP)
	get_tree().network_peer = global.network
	$GUI.get_node("Chat/ID").text = str(get_tree().get_network_unique_id())
	pass

remote func _spawn_player(id : int, NAME : String):
	var new_player = player_file.instance()
	new_player.name = str(id)
	new_player.NAME = NAME
	
	$Players.add_child(new_player)
	
	if id == get_tree().get_network_unique_id():
		global.MyPlayer = NAME
	
	_set_username(id, NAME)
	pass

remote func _set_username(id : int, NAME : String):
	global.user_names[id] = NAME
	$Players.get_node(str(id)).NAME = NAME
	
	$GUI/Entities._update_list()
	pass
