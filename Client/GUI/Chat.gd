extends VBoxContainer

func _ready():
	get_tree().multiplayer.connect("network_peer_packet", self, "_message_recieved")
	$Input.connect("text_entered", self, "_send_message")
	pass

func _message_recieved(id, msg):
	$Output.add_text(str(id) + ": " + str(msg.get_string_from_ascii()) + "\n")
	pass

func _send_message(text):
	var bytes = str(text).to_ascii()
	get_tree().multiplayer.send_bytes(bytes, 0)
	_message_recieved("Me", bytes)
	$Input.text = ""
	pass
