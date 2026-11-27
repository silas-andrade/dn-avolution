extends Node2D

func gerar_personagem_aleatorio() -> void:
	var bases_nitrogenadas: Array[Array] = Global.bases_nitrogenadas
	var par_sorteado1: Array[String] = []
	var par_sorteado2: Array[String] = []

	# Gerar Acessório
	# par_sorteado1.assign(bases_nitrogenadas.pick_random())
	# Global.acessorios_bases = par_sorteado1.duplicate()
	
	# Gerar tipo de corpo
	par_sorteado1.assign(bases_nitrogenadas.pick_random())
	Global.tipo_corpo_bases = par_sorteado1.duplicate()
	
	# Gerar Tipo Boca
	# par_sorteado1.assign(bases_nitrogenadas.pick_random())
	# Global.tipo_bocas_bases = par_sorteado1.duplicate()

	# Gerar tom de pele
	par_sorteado1.assign(bases_nitrogenadas.pick_random())
	par_sorteado2.assign(bases_nitrogenadas.pick_random())
	Global.tom_pele_bases = par_sorteado1.duplicate() + par_sorteado2.duplicate()
	
	# Gerar cor de cabelo
	par_sorteado1.assign(bases_nitrogenadas.pick_random())
	par_sorteado2.assign(bases_nitrogenadas.pick_random())
	Global.cor_cabelo_bases = par_sorteado1.duplicate() + par_sorteado2.duplicate()


	# Gerar tipo de olho
	par_sorteado1.assign(bases_nitrogenadas.pick_random())
	par_sorteado2.assign(bases_nitrogenadas.pick_random())
	Global.tipo_olho_bases = par_sorteado1.duplicate() + par_sorteado2.duplicate()
	

func _on_jogar_button_pressed() -> void:
	gerar_personagem_aleatorio()
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
