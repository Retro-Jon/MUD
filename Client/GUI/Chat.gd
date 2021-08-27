extends VBoxContainer

func _ready():
	get_tree().multiplayer.connect("network_peer_packet", self, "_message_recieved")
	$Input.connect("text_entered", self, "_send_message")
	get_parent().get_node("Entities").connect("Player_Targeted", self, "Player_Targeted")
	get_parent().get_node("Entities").connect("MOB_Targeted", self, "MOB_Targeted")
	pass

func _message_recieved(id, msg):
	if id == 1:
		$Output.add_text(str(msg.get_string_from_ascii()) + "\n")
	else:
		$Output.add_text(str(global.user_names[id]) + ": " + str(msg.get_string_from_ascii()) + "\n")
	pass

func _send_message(text : String):
	var message = text
	var arguments = message.split(" ")
	
	if text.begins_with("whisper"):
		if arguments.size() >= 3:
			var id : int
			
			for i in global.user_names.keys():
				if global.user_names[i] == arguments[1]:
					id = i
					break
			
			message = ""
			var text_args : Array = []
			
			for a in arguments.size():
				if a > 2:
					text_args.append(arguments[a])
			
			for s in text_args:
				message += s
			
			get_tree().multiplayer.send_bytes(str(arguments[2]).to_ascii(), id)
	else:
		var bytes = str(message).to_ascii()
		get_tree().multiplayer.send_bytes(bytes, 1)
	
	$Input.text = ""
	pass

func Player_Targeted(player):
	$Input.text += player
	pass

func MOB_Targeted(MOB):
	$Input.text += MOB
	pass
