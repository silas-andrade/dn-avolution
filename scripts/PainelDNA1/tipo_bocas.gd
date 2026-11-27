extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	alterar_texturas_seletores_tipo_bocas()


func alterar_texturas_seletores_tipo_bocas() -> void:
	$"tipo_bocas1".get_node("DNA").texture = load(Global.textures[Global.tipo_bocas_bases[0]])
	$"tipo_bocas2".get_node("DNA").texture = load(Global.textures[Global.tipo_bocas_bases[1]])

	
func alterar_bases_tipo_bocas(base: String) -> void:
	base = base.to_upper()
	if Global.seletor_selecionado == $"tipo_bocas1":
		if base == "A":
			Global.tipo_bocas_bases[0] = base
			Global.tipo_bocas_bases[1] = "T"
		
		if base == "T":
			Global.tipo_bocas_bases[0] = base
			Global.tipo_bocas_bases[1] = "A"
		
		if base == "C":
			Global.tipo_bocas_bases[0] = base
			Global.tipo_bocas_bases[1] = "G"
		
		if base == "G":
			Global.tipo_bocas_bases[0] = base
			Global.tipo_bocas_bases[1] = "C"
	
	elif Global.seletor_selecionado == $"tipo_bocas2":
		if base == "A":
			Global.tipo_bocas_bases[1] = base
			Global.tipo_bocas_bases[0] = "T"
		
		if base == "T":
			Global.tipo_bocas_bases[1] = base
			Global.tipo_bocas_bases[0] = "A"
		
		if base == "C":
			Global.tipo_bocas_bases[1] = base
			Global.tipo_bocas_bases[0] = "G"
		
		if base == "G":
			Global.tipo_bocas_bases[1] = base
			Global.tipo_bocas_bases[0] = "C"
