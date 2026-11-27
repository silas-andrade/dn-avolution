extends Node2D

# Painés
@onready var Painel1 = $PaineisDNA/PainelDNA1
@onready var Painel2 = $PaineisDNA/PainelDNA2

# Painel 1
@onready var tipo_cabelo: Node2D = $PaineisDNA/PainelDNA1/Seletores/tipo_cabelo
@onready var acessorios: Node2D = $PaineisDNA/PainelDNA1/Seletores/acessorios
@onready var pelos_faciais: Node2D = $PaineisDNA/PainelDNA1/Seletores/pelos_faciais
@onready var tipo_bocas: Node2D = $PaineisDNA/PainelDNA1/Seletores/tipo_bocas

# Painel 2
@onready var tipo_corpo: Node2D = $PaineisDNA/PainelDNA2/Seletores/tipo_corpo
@onready var tipo_olho: Node2D = $PaineisDNA/PainelDNA2/Seletores/tipo_olho
@onready var tom_pele: Node2D = $PaineisDNA/PainelDNA2/Seletores/tom_pele
@onready var cor_cabelo: Node2D = $PaineisDNA/PainelDNA2/Seletores/cor_cabelo

@onready var personagem: Node2D = $PaineisDNA/Personagem


func _ready() -> void:
	personagem.atualizar_personagens()
	if Global.pagina_atual == 1:
		Painel1.visible = true
		Painel2.visible = false

func _process(delta: float) -> void:
	personagem.atualizar_personagens()
	if Global.pagina_atual == 1:
		Painel1.visible = true
		Painel2.visible = false
	elif Global.pagina_atual == 2:
		Painel1.visible = false
		Painel2.visible = true
	else:
		Global.pagina_atual = 1
		Painel1.visible = true
		Painel2.visible = false
		

func alterar_bases_pelo_seletor_selecionado(seletor_nome: String, base: String):
	if Global.pagina_atual == 1:
		if seletor_nome == "tipo_cabelo":
			tipo_cabelo.alterar_bases_tipo_cabelo(base)
		
		elif seletor_nome == "acessorios":
			acessorios.alterar_bases_acessorios(base)
		
		elif seletor_nome == "pelos_faciais":
			pelos_faciais.alterar_bases_pelos_faciais(base)
		
		elif seletor_nome == "tipo_bocas":
			tipo_bocas.alterar_bases_tipo_bocas(base)

	if Global.pagina_atual == 2:
		if seletor_nome == "cor_cabelo":
			cor_cabelo.alterar_bases_cor_cabelo(base)
		
		elif seletor_nome == "tom_pele":
			tom_pele.alterar_bases_tom_pele(base)
		
		elif seletor_nome == "tipo_olho":
			tipo_olho.alterar_bases_tipo_olho(base)
			
		elif seletor_nome == "tipo_corpo":
			tipo_corpo.alterar_bases_tipo_corpo(base)
	

func alterar_textura_para_nao_selecionado_caixa():
	Global.seletor_selecionado.get_node("button").texture_normal = load("res://assets/Tela do Jogo/seletores/CaixaSeletora1.png")

func definir_global_selecionado_nulo():
	Global.seletor_selecionado = null

func _on_a_pressed() -> void:
	var seletor = Global.seletor_selecionado
	if seletor != null:
		var seletor_nome = seletor.get_parent().name

		alterar_bases_pelo_seletor_selecionado(seletor_nome, "A")
		alterar_texturas_globais()
		alterar_textura_para_nao_selecionado_caixa()
		definir_global_selecionado_nulo()


func _on_c_pressed() -> void:
	var seletor = Global.seletor_selecionado
	if seletor != null:
		var seletor_nome = seletor.get_parent().name
		
		alterar_bases_pelo_seletor_selecionado(seletor_nome, "C")
				
		alterar_texturas_globais()
		alterar_textura_para_nao_selecionado_caixa()
		definir_global_selecionado_nulo()

func _on_g_pressed() -> void:
	var seletor = Global.seletor_selecionado
	if seletor != null:
		var seletor_nome = seletor.get_parent().name
		
		alterar_bases_pelo_seletor_selecionado(seletor_nome, "G")
				
		alterar_texturas_globais()
		alterar_textura_para_nao_selecionado_caixa()
		definir_global_selecionado_nulo()

func _on_t_pressed() -> void:
	var seletor = Global.seletor_selecionado
	if seletor != null:
		var seletor_nome = seletor.get_parent().name
		
		alterar_bases_pelo_seletor_selecionado(seletor_nome, "T")
				
		alterar_texturas_globais()
		alterar_textura_para_nao_selecionado_caixa()
		definir_global_selecionado_nulo()
		
	
func _on_botão_exportar_pressed() -> void:
	# Ajuste o caminho para o seu nó LineEdit:
	var texto_usuario: String = $Imagens2/CaixadeTexto/TextEdit.text.strip_edges()
	
	# 1. Calcula a área dos sprites visíveis
	var area := Rect2()
	var primeiro := true
	for s in $PaineisDNA/Personagem.get_children():
		if s is Sprite2D and s.visible and s.texture:
			var r: Rect2 = s.get_global_transform() * s.get_rect()
			area = r if primeiro else area.merge(r)
			primeiro = false
			
	if primeiro:
		push_warning("Nenhum sprite visível encontrado.")
		return

	# 2. Viewport com fundo transparente do tamanho dessa área
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.size = Vector2i(area.size.ceil())
	vp.render_target_update_mode = SubViewport.UPDATE_ONCE
	add_child(vp)

	# 3. Copia os sprites mantendo ordem e transformação
	for s in $PaineisDNA/Personagem.get_children():
		if s is Sprite2D and s.visible and s.texture:
			var c: Sprite2D = s.duplicate()
			c.transform = s.get_global_transform()
			c.position -= area.position
			vp.add_child(c)

	# 4. Espera renderizar e captura
	await RenderingServer.frame_post_draw
	var img_personagem: Image = vp.get_texture().get_image()
	vp.queue_free()
	
	# 5. Converte imagens e fonte da Godot para Base64
	var personagem_b64 := Marshalls.raw_to_base64(img_personagem.save_png_to_buffer())
	
	var tex_template := load("res://template.png") as Texture2D
	var template_b64 := Marshalls.raw_to_base64(tex_template.get_image().save_png_to_buffer())
	
	# Troque pelo caminho real do arquivo .ttf ou .otf na sua pasta res://
	var fonte_bytes := FileAccess.get_file_as_bytes("res://assets/ui/ARCADE_I.TTF")
	var fonte_b64 := Marshalls.raw_to_base64(fonte_bytes)
	
	# 6. Gera e abre o HTML pronto para impressão em A5
	var html := _gerar_html_a5(template_b64, personagem_b64, fonte_b64, texto_usuario)
	
	var caminho_html := "user://ficha_a5.html"
	var arquivo := FileAccess.open(caminho_html, FileAccess.WRITE)
	if arquivo:
		arquivo.store_string(html)
		arquivo.close()
		OS.shell_open(ProjectSettings.globalize_path(caminho_html))


func _gerar_html_a5(template_b64: String, personagem_b64: String, fonte_b64: String, texto: String) -> String:
	# Evita que caracteres como < ou > digitados pelo jogador quebrem o HTML
	var texto_seguro := texto.xml_escape()
	
	return """<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Impressão A5 - Feira de Ciências</title>
<style>
	/* Carrega a fonte personalizada da pasta do jogo */
	@font-face {
		font-family: 'FonteLocal';
		src: url('data:font/ttf;base64,%s') format('truetype');
		font-weight: normal;
		font-style: normal;
	}

	/* Configura a folha exatamente para A5 (148mm x 210mm) sem margens */
	@page {
		size: A5 portrait;
		margin: 0;
	}
	* {
		box-sizing: border-box;
		margin: 0;
		padding: 0;
	}
	body {
		width: 148mm;
		height: 210mm;
		position: relative;
		overflow: hidden;
		-webkit-print-color-adjust: exact;
		print-color-adjust: exact;
	}
	.template {
		width: 148mm;
		height: 210mm;
		object-fit: fill;
		position: absolute;
		top: 0;
		left: 0;
		z-index: 1;
	}
	/* Área exata do quadrado branco da Polaroid */
	.foto-personagem {
		position: absolute;
		top: 26.2%%;
		left: 17.2%%;
		width: 65.6%%;
		height: 44.0%%;
		z-index: 2;
		display: flex;
		align-items: center;
		justify-content: center;
		padding: 2mm;
	}
	.foto-personagem img {
		max-width: 100%%;
		max-height: 100%%;
		object-fit: contain;
	}
	/* Faixa inferior da Polaroid para o texto do LineEdit */
	.legenda-polaroid {
		position: absolute;
		top: 70.2%%;
		left: 14.0%%;
		width: 72.0%%;
		height: 10.5%%;
		z-index: 3;
		display: flex;
		align-items: center;
		justify-content: center;
		text-align: center;
		font-family: 'FonteLocal', sans-serif;
		font-size: 25pt;
		color: #1e293b;
		padding: 0 4mm;
		word-break: break-word;
		white-space: pre-wrap;
	}
</style>
</head>
<body>
	<img class="template" src="data:image/png;base64,%s" />
	
	<div class="foto-personagem">
		<img src="data:image/png;base64,%s" />
	</div>

	<div class="legenda-polaroid">%s</div>

	<script>
		window.onload = function() {
			setTimeout(function() {
				window.print();
			}, 300);
		};
	</script>
</body>
</html>""" % [fonte_b64, template_b64, personagem_b64, texto_seguro]

	
func _on_botão_voltar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func alterar_texturas_globais() -> void:
	if Global.pagina_atual == 1:
		tipo_cabelo.alterar_texturas_seletores_tipo_cabelo()
		acessorios.alterar_texturas_seletores_acessorios()
		pelos_faciais.alterar_texturas_seletores_pelos_faciais()
		tipo_bocas.alterar_texturas_seletores_tipo_bocas()
	
	if Global.pagina_atual == 2:
		cor_cabelo.alterar_texturas_seletores_cor_cabelo()
		tom_pele.alterar_texturas_seletores_tom_pele()
		tipo_olho.alterar_texturas_seletores_tipo_olho()
		tipo_corpo.alterar_texturas_seletores_tipo_corpo()
	
	personagem.atualizar_personagens()
