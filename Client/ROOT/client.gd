extends Node

var IP = "127.0.0.1"
var PORT = 2048

var network = NetworkedMultiplayerENet.new()

func _ready():
	network.create_client(IP, PORT)
	print("Cient created on PORT: ", PORT, " at IP: ", IP)
	get_tree().network_peer = network
	$GUI.get_node("Chat/ID").text = str(get_tree().get_network_unique_id())
	pass
