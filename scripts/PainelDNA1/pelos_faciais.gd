extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	alterar_texturas_seletores_pelos_faciais()


func alterar_texturas_seletores_pelos_faciais() -> void:
	$"1".get_node("DNA").texture = load(Global.textures[Global.pelos_faciais_bases[0]])
	$"2".get_node("DNA").texture = load(Global.textures[Global.pelos_faciais_bases[1]])
	
func alterar_bases_pelos_faciais(base: String) -> void:
	base = base.to_upper()
	if Global.seletor_selecionado == $"1":
		if base == "A":
			Global.pelos_faciais_bases[0] = base
			Global.pelos_faciais_bases[1] = "T"
		
		if base == "T":
			Global.pelos_faciais_bases[0] = base
			Global.pelos_faciais_bases[1] = "A"
		
		if base == "C":
			Global.pelos_faciais_bases[0] = base
			Global.pelos_faciais_bases[1] = "G"
		
		if base == "G":
			Global.pelos_faciais_bases[0] = base
			Global.pelos_faciais_bases[1] = "C"
	
	elif Global.seletor_selecionado == $"2":
		if base == "A":
			Global.pelos_faciais_bases[1] = base
			Global.pelos_faciais_bases[0] = "T"
		
		if base == "T":
			Global.pelos_faciais_bases[1] = base
			Global.pelos_faciais_bases[0] = "A"
		
		if base == "C":
			Global.pelos_faciais_bases[1] = base
			Global.pelos_faciais_bases[0] = "G"
		
		if base == "G":
			Global.pelos_faciais_bases[1] = base
			Global.pelos_faciais_bases[0] = "C"
