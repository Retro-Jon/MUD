extends VBoxContainer

func _ready():
	get_tree().multiplayer.connect("network_peer_packet", self, "_message_recieved")
	$Input.connect("text_entered", self, "_send_message")
	pass

func _message_recieved(id, msg):
	var username = str(id)
	
	if global.user_names.has(id):
		username = global.user_names[id]
	
	$Output.add_text(username + ": " + str(msg.get_string_from_ascii()) + "\n")
	pass

func _send_message(text):
	var bytes = str(text).to_ascii()
	get_tree().multiplayer.send_bytes(bytes, 1)
	_message_recieved(global.MyPlayer, bytes)
	$Input.text = ""
	pass
