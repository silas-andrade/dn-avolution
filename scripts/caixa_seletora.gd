extends Node2D

func _on_button_pressed() -> void:
	Global.seletor_selecionado = self
	Global.seletor_selecionado.get_node("button").texture_normal = load("res://assets/Tela do Jogo/seletores/CaixaSeletora2.png")

func _process(delta: float) -> void:
	if Global.seletor_selecionado !=  self:
		self.get_node("button").texture_normal = load("res://assets/Tela do Jogo/seletores/CaixaSeletora1.png")
