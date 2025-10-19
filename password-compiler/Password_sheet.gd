extends Node

func _ready() -> void:

	for letter in " ABCDEFGHIJKLMNOPQRSTUVWXYZ":
		var node_name = "Space=" if letter == " " else str(letter) + "="
		if has_node(node_name):
			var node = get_node(node_name)
			var saved = GameState.get_code(letter)
			if saved != "":
				node.text = saved

			node.text_changed.connect(func():
				GameState.set_code(letter, node.text)
				GameState.save_codes())
				
