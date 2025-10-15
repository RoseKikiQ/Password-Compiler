extends TextEdit

func _on_text_changed() -> void:
	var output_box = $"../TextEdit2"  
	output_box.text = encode_text(text)
	var other_text_edit = $"../TextEdit2"
	

func encode_text(input_text: String) -> String:
	var code_map = {
		" ": "000",
		"A": "001", "B": "002", "C": "010", "D": "011", "E": "012",
		"F": "020", "G": "021", "H": "022",
		"I": "100", "J": "101", "K": "102",
		"L": "110", "M": "111", "N": "112",
		"O": "120", "P": "121", "Q": "122",
		"R": "200", "S": "201", "T": "202",
		"U": "210", "V": "211", "W": "212",
		"X": "220", "Y": "221", "Z": "222"
	}

	var result = ""
	for char in input_text:
		var c = char.to_upper()
		if code_map.has(c):
			result += code_map[c] + " "
		else:
			result += char + " "  

	return result.strip_edges()

  
