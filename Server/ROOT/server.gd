extends Node

var PORT = 2048
var network = NetworkedMultiplayerENet.new()

func _ready():
	network.create_server(PORT)
	print("Server Created on PORT: ", PORT)
	get_tree().network_peer = network
	get_tree().multiplayer.connect("network_peer_packet", self, "_message_recieved")
	print("Server Started")
	pass

func _message_recieved(id, msg):
	var t : String = msg.get_string_from_ascii()
	print(id, ": ", t)
	pass
