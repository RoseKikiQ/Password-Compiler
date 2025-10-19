extends Node

var code_values: Dictionary = {}

func set_code(letter: String, value: String) -> void:
	code_values[letter] = value

func get_code(letter: String) -> String:
	return code_values.get(letter, "")

func save_codes() -> void:
	var f = FileAccess.open("user://codes.save", FileAccess.WRITE)
	f.store_var(code_values)
	f.close()
