extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	alterar_texturas_seletores_acessorios()


func alterar_texturas_seletores_acessorios() -> void:
	$"1".get_node("DNA").texture = load(Global.textures[Global.acessorios_bases[0]])
	$"2".get_node("DNA").texture = load(Global.textures[Global.acessorios_bases[1]])
	
func alterar_bases_acessorios(base: String) -> void:
	base = base.to_upper()
	if Global.seletor_selecionado == $"1":
		if base == "A":
			Global.acessorios_bases[0] = base
			Global.acessorios_bases[1] = "T"
		
		if base == "T":
			Global.acessorios_bases[0] = base
			Global.acessorios_bases[1] = "A"
		
		if base == "C":
			Global.acessorios_bases[0] = base
			Global.acessorios_bases[1] = "G"
		
		if base == "G":
			Global.acessorios_bases[0] = base
			Global.acessorios_bases[1] = "C"
	
	elif Global.seletor_selecionado == $"2":
		if base == "A":
			Global.acessorios_bases[1] = base
			Global.acessorios_bases[0] = "T"
		
		if base == "T":
			Global.acessorios_bases[1] = base
			Global.acessorios_bases[0] = "A"
		
		if base == "C":
			Global.acessorios_bases[1] = base
			Global.acessorios_bases[0] = "G"
		
		if base == "G":
			Global.acessorios_bases[1] = base
			Global.acessorios_bases[0] = "C"
