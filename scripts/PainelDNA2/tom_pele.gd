extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	alterar_texturas_seletores_tom_pele()


func alterar_texturas_seletores_tom_pele() -> void:
	$"1".get_node("DNA").texture = load(Global.textures[Global.tom_pele_bases[0]])
	$"2".get_node("DNA").texture = load(Global.textures[Global.tom_pele_bases[1]])
	$"3".get_node("DNA").texture = load(Global.textures[Global.tom_pele_bases[2]])
	$"4".get_node("DNA").texture = load(Global.textures[Global.tom_pele_bases[3]])

	
func alterar_bases_tom_pele(base: String) -> void:
	base = base.to_upper()
	if Global.seletor_selecionado == $"1":
		if base == "A":
			Global.tom_pele_bases[0] = base
			Global.tom_pele_bases[1] = "T"
		
		if base == "T":
			Global.tom_pele_bases[0] = base
			Global.tom_pele_bases[1] = "A"
		
		if base == "C":
			Global.tom_pele_bases[0] = base
			Global.tom_pele_bases[1] = "G"
		
		if base == "G":
			Global.tom_pele_bases[0] = base
			Global.tom_pele_bases[1] = "C"
	
	elif Global.seletor_selecionado == $"2":
		if base == "A":
			Global.tom_pele_bases[1] = base
			Global.tom_pele_bases[0] = "T"
		
		if base == "T":
			Global.tom_pele_bases[1] = base
			Global.tom_pele_bases[0] = "A"
		
		if base == "C":
			Global.tom_pele_bases[1] = base
			Global.tom_pele_bases[0] = "G"
		
		if base == "G":
			Global.tom_pele_bases[1] = base
			Global.tom_pele_bases[0] = "C"
		
	elif Global.seletor_selecionado == $"3":
		if base == "A":
			Global.tom_pele_bases[2] = base
			Global.tom_pele_bases[3] = "T"
		
		if base == "T":
			Global.tom_pele_bases[2] = base
			Global.tom_pele_bases[3] = "A"
		
		if base == "C":
			Global.tom_pele_bases[2] = base
			Global.tom_pele_bases[3] = "G"
		
		if base == "G":
			Global.tom_pele_bases[2] = base
			Global.tom_pele_bases[3] = "C"
		
	elif Global.seletor_selecionado == $"4":
		if base == "A":
			Global.tom_pele_bases[3] = base
			Global.tom_pele_bases[2] = "T"
		
		if base == "T":
			Global.tom_pele_bases[3] = base
			Global.tom_pele_bases[2] = "A"
		
		if base == "C":
			Global.tom_pele_bases[3] = base
			Global.tom_pele_bases[2] = "G"
		
		if base == "G":
			Global.tom_pele_bases[3] = base
			Global.tom_pele_bases[2] = "C"
