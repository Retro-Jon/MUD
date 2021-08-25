extends Node

var PORT = 2048
var network = NetworkedMultiplayerENet.new()

var user_names : Dictionary = {}

func _ready():
	network.create_server(PORT)
	print("Server Created on PORT: ", PORT)
	get_tree().network_peer = network
	get_tree().multiplayer.connect("network_peer_connected", self, "_add_user")
	get_tree().multiplayer.connect("network_peer_packet", self, "_message_recieved")
	print("Server Started")
	pass

func _add_user(id):
	user_names.keys().append(id)
	user_names[id] = str(id)
	
	for player in user_names.keys:
		pass
	
	rpc("_spawn_player", id, str(id))
	pass

func _message_recieved(id, message):
	var text : String = message.get_string_from_ascii()
	print(id, ": ", text)
	
	if text.begins_with("set username: "):
		var NAME = text.split(": ")
		print(NAME)
		if NAME.size() == 2:
			user_names[id] = NAME[1]
			print(user_names[id])
			rpc("_set_username", id, NAME[1])
	else:
		get_tree().multiplayer.send_bytes(message, 0)
	pass
