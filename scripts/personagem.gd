extends Node2D


func atualizar_personagens() -> void:
	var acessorios = Global.acessorios_bases
	var tom_pele = Global.tom_pele_bases
	var cor_cabelo = Global.cor_cabelo_bases
	var tipo_cabelo = Global.tipo_cabelo_bases
	var tipo_olho = Global.tipo_olho_bases
	var pelos_faciais = Global.pelos_faciais_bases
	var tipo_corpo = Global.tipo_corpo_bases
	var caracteristicas = Global.caracteristicas
	var tipo_bocas = Global.tipo_bocas_bases
	var tom_pele_hex = caracteristicas["tom_pele"]["{str1},{str2}".format({"str1": tom_pele[0], "str2": tom_pele[1]})]["{str3},{str4}".format({"str3": tom_pele[2], "str4": tom_pele[3]})]
	var tipo_corpo_path = caracteristicas["tipo_corpo"]["{str1},{str2}".format({"str1": tipo_corpo[0], "str2": tipo_corpo[1]})]
	
	#$corpo.texture = load(tipo_corpo_path[0])
	$corpo.modulate = tom_pele_hex
	$roupa.texture = load(tipo_corpo_path[0])
	
	$"boca".texture = load(caracteristicas["tipo_bocas"]["{str1},{str2}".format({"str1": tipo_bocas[0], "str2": tipo_bocas[1]})])

	$"pescoço".texture = load(tipo_corpo_path[1])
	$"pescoço".modulate = tom_pele_hex

	var tipo_cabelo_path = caracteristicas["tipo_cabelo"]["{str1},{str2}".format({"str1": tipo_cabelo[0], "str2": tipo_cabelo[1]})]["{str3},{str4}".format({"str3": tipo_cabelo[2], "str4": tipo_cabelo[3]})]
	var cor_cabelo_hex = caracteristicas["cor_cabelo"]["{str1},{str2}".format({"str1": cor_cabelo[0], "str2": cor_cabelo[1]})]["{str3},{str4}".format({"str3": cor_cabelo[2], "str4": cor_cabelo[3]})]
	
	if tipo_cabelo_path != null:
		$cabelo.texture = load(tipo_cabelo_path)
		$cabelo.modulate = cor_cabelo_hex
	else:
		$cabelo.texture = null
		
		
	if caracteristicas["acessorio"]["{str1},{str2}".format({"str1": acessorios[0], "str2": acessorios[1]})] != null:
		$acessorios.texture = load(caracteristicas["acessorio"]["{str1},{str2}".format({"str1": acessorios[0], "str2": acessorios[1]})])
	else:
		$acessorios.texture = null
	
	if caracteristicas["pelos_faciais"]["{str1},{str2}".format({"str1": pelos_faciais[0], "str2": pelos_faciais[1]})] != null:
		$pelos_faciais.texture = load(caracteristicas["pelos_faciais"]["{str1},{str2}".format({"str1": pelos_faciais[0], "str2": pelos_faciais[1]})])
		$pelos_faciais.modulate = cor_cabelo_hex
		
	else:
		$pelos_faciais.texture = null
		
	$olho.texture = load(caracteristicas["tipo_olho"]["{str1},{str2}".format({"str1": tipo_olho[0], "str2": tipo_olho[1]})]["{str3},{str4}".format({"str3": tipo_olho[2], "str4": tipo_olho[3]})])
