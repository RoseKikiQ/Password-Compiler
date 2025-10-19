extends TextEdit

func _on_text_changed() -> void:
	var output_box = $"../Output" 
	output_box.text = encode_text(text)
	
func encode_text(input_text: String) -> String:
	var sheet_scene = load("res://Password Sheet.tscn")
	var sheet = sheet_scene.instantiate()
	var code_map = {
		" ": GameState.get_code(" ") if GameState.get_code(" ") != "" else sheet.get_node("Space=").text,
		"A": GameState.get_code("A") if GameState.get_code("A") != "" else sheet.get_node("A=").text,
		"B": GameState.get_code("B") if GameState.get_code("B") != "" else sheet.get_node("B=").text,
		"C": GameState.get_code("C") if GameState.get_code("C") != "" else sheet.get_node("C=").text,
		"D": GameState.get_code("D") if GameState.get_code("D") != "" else sheet.get_node("D=").text,
		"E": GameState.get_code("E") if GameState.get_code("E") != "" else sheet.get_node("E=").text,
		"F": GameState.get_code("F") if GameState.get_code("F") != "" else sheet.get_node("F=").text,
		"G": GameState.get_code("G") if GameState.get_code("G") != "" else sheet.get_node("G=").text,
		"H": GameState.get_code("H") if GameState.get_code("H") != "" else sheet.get_node("H=").text,
		"I": GameState.get_code("I") if GameState.get_code("I") != "" else sheet.get_node("I=").text,
		"J": GameState.get_code("J") if GameState.get_code("J") != "" else sheet.get_node("J=").text,
		"K": GameState.get_code("K") if GameState.get_code("K") != "" else sheet.get_node("K=").text,
		"L": GameState.get_code("L") if GameState.get_code("L") != "" else sheet.get_node("L=").text,
		"M": GameState.get_code("M") if GameState.get_code("M") != "" else sheet.get_node("M=").text,
		"N": GameState.get_code("N") if GameState.get_code("N") != "" else sheet.get_node("N=").text,
		"O": GameState.get_code("O") if GameState.get_code("O") != "" else sheet.get_node("O=").text,
		"P": GameState.get_code("P") if GameState.get_code("P") != "" else sheet.get_node("P=").text,
		"Q": GameState.get_code("Q") if GameState.get_code("Q") != "" else sheet.get_node("Q=").text,
		"R": GameState.get_code("R") if GameState.get_code("R") != "" else sheet.get_node("R=").text,
		"S": GameState.get_code("S") if GameState.get_code("S") != "" else sheet.get_node("S=").text,
		"T": GameState.get_code("T") if GameState.get_code("T") != "" else sheet.get_node("T=").text,
		"U": GameState.get_code("U") if GameState.get_code("U") != "" else sheet.get_node("U=").text,
		"V": GameState.get_code("V") if GameState.get_code("V") != "" else sheet.get_node("V=").text,
		"W": GameState.get_code("W") if GameState.get_code("W") != "" else sheet.get_node("W=").text,
		"X": GameState.get_code("X") if GameState.get_code("X") != "" else sheet.get_node("X=").text,
		"Y": GameState.get_code("Y") if GameState.get_code("Y") != "" else sheet.get_node("Y=").text,
		"Z": GameState.get_code("Z") if GameState.get_code("Z") != "" else sheet.get_node("Z=").text
	}

	var result = ""
	for char in input_text:
		var c = char.to_upper()
		if code_map.has(c):
			result += code_map[c] + " "
		else:
			result += char + " "

	return result.strip_edges()
