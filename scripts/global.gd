extends Node

var bases_nitrogenadas: Array[Array] = [["A", "T"], ["C", "G"], ["T", "A"], ["G", "C"]]

var tom_pele_bases: Array[String] = ["A", "T", "C", "G"]
var cor_cabelo_bases: Array[String] = ["A", "T", "C", "G"]
var acessorios_bases: Array[String] = ["A", "T", "A", "T"]
var tipo_cabelo_bases: Array[String] = ["A", "T", "C", "G"]
var tipo_olho_bases: Array[String] = ["A", "T", "C", "G"]
var pelos_faciais_bases: Array[String] = ["A", "T"]
var tipo_corpo_bases: Array[String] = ["T", "A"]
var tipo_bocas_bases: Array[String] = ["A", "T"]

var seletor_selecionado: Node = null

var pagina_atual: int = 1

const textures = {
	"A": "res://assets/Tela do Jogo/seletores/Bases Nitrogenadas/A.png",
	"T": "res://assets/Tela do Jogo/seletores/Bases Nitrogenadas/T.png",
	"C": "res://assets/Tela do Jogo/seletores/Bases Nitrogenadas/C.png",
	"G": "res://assets/Tela do Jogo/seletores/Bases Nitrogenadas/G.png"
	}

const caracteristicas = {
	"tom_pele": {
		"A,T": {
			"A,T": "#F5DCC6",
			"T,A": "#F0D0B4",
			"C,G": "#EBC4A3",
			"G,C": "#E4B793"
			},
		"T,A": {
			"A,T": "#DDAB84",
			"T,A": "#D49F76",
			"C,G": "#CB9368",
			"G,C": "#C1865B"
			},
		"C,G": {
			"A,T": "#B5794F",
			"T,A": "#A96D45",
			"C,G": "#9C613C",
			"G,C": "#8F5634"
			},
		"G,C": {
			"A,T": "#814B2D",
			"T,A": "#734127",
			"C,G": "#653822",
			"G,C": "#572F1E"
			}
	},
	"cor_cabelo": {
		"A,T": {
			"A,T": "#f3e5ab",
			"T,A": "#ebd18a",
			"C,G": "#ddb45c",
			"G,C": "#c99a42"
			},
		"T,A": {
			"A,T": "#a67b5b",
			"T,A": "#8b5e3c",
			"C,G": "#6f4a2f",
			"G,C": "#4a3224"
			},
		"C,G": {
			"A,T": "#292522",
			"T,A": "#171717",
			"C,G": "#18212d",
			"G,C": "#343434"
			},
		"G,C": {
			"A,T": "#25a85a",
			"T,A": "#2878d0",
			"C,G": "#d93636",
			"G,C": "#9e9e9e"
			}
	},
	"tipo_cabelo": {
		"A,T": {"A,T": null, "T,A": "res://assets/Elementos Personagem/Cabelos/1.png", "C,G": "res://assets/Elementos Personagem/Cabelos/2.png", "G,C": "res://assets/Elementos Personagem/Cabelos/3.png"},
		"T,A": {"A,T": "res://assets/Elementos Personagem/Cabelos/4.png", "T,A": "res://assets/Elementos Personagem/Cabelos/5.png", "C,G": "res://assets/Elementos Personagem/Cabelos/6.png", "G,C": "res://assets/Elementos Personagem/Cabelos/7.png"},
		"C,G": {"A,T": "res://assets/Elementos Personagem/Cabelos/8.png", "T,A": "res://assets/Elementos Personagem/Cabelos/9.png", "C,G": "res://assets/Elementos Personagem/Cabelos/10.png", "G,C": "res://assets/Elementos Personagem/Cabelos/11.png"},
		"G,C": {"A,T": "res://assets/Elementos Personagem/Cabelos/12.png", "T,A": "res://assets/Elementos Personagem/Cabelos/13.png", "C,G": "res://assets/Elementos Personagem/Cabelos/14.png", "G,C": "res://assets/Elementos Personagem/Cabelos/15.png"}
	},
	"pelos_faciais": {
		"A,T": null,
		"T,A": "res://assets/Elementos Personagem/PelosFaciais/cavanhaque.png",
		"C,G": "res://assets/Elementos Personagem/PelosFaciais/bigode.png",
		"G,C": "res://assets/Elementos Personagem/PelosFaciais/barba.png"
	},
	"acessorio": {
		"A,T": null,
		"T,A": "res://assets/Elementos Personagem/Acessorios/Óculos.png",
		"C,G": "res://assets/Elementos Personagem/Acessorios/Brinco.png",
		"G,C": "res://assets/Elementos Personagem/Acessorios/Boné.png"
	},
	"tipo_corpo": {
		"A,T": ["res://assets/Elementos Personagem/Roupas/1.png", "res://assets/Elementos Personagem/Pescoço/1.png", "res://assets/Elementos Personagem/bocas/1.png", ],
		"T,A": ["res://assets/Elementos Personagem/Roupas/2.png", "res://assets/Elementos Personagem/Pescoço/2.png", "res://assets/Elementos Personagem/bocas/2.png", ],
		"C,G": ["res://assets/Elementos Personagem/Roupas/3.png", "res://assets/Elementos Personagem/Pescoço/3.png", "res://assets/Elementos Personagem/bocas/3.png", ],
		"G,C": ["res://assets/Elementos Personagem/Roupas/4.png", "res://assets/Elementos Personagem/Pescoço/4.png", "res://assets/Elementos Personagem/bocas/4.png", ]
	},
	"tipo_olho": {
		"A,T": {"A,T": "res://assets/Elementos Personagem/Olhos/1.png", "T,A": "res://assets/Elementos Personagem/Olhos/2.png", "C,G": "res://assets/Elementos Personagem/Olhos/3.png", "G,C": "res://assets/Elementos Personagem/Olhos/4.png"},
		"T,A": {"A,T": "res://assets/Elementos Personagem/Olhos/5.png", "T,A": "res://assets/Elementos Personagem/Olhos/6.png", "C,G": "res://assets/Elementos Personagem/Olhos/7.png", "G,C": "res://assets/Elementos Personagem/Olhos/8.png"},
		"C,G": {"A,T": "res://assets/Elementos Personagem/Olhos/9.png", "T,A": "res://assets/Elementos Personagem/Olhos/10.png", "C,G": "res://assets/Elementos Personagem/Olhos/11.png", "G,C": "res://assets/Elementos Personagem/Olhos/12.png"},
		"G,C": {"A,T": "res://assets/Elementos Personagem/Olhos/13.png", "T,A": "res://assets/Elementos Personagem/Olhos/14.png", "C,G": "res://assets/Elementos Personagem/Olhos/15.png", "G,C": "res://assets/Elementos Personagem/Olhos/16.png"}
	},
	"tipo_bocas": {
		"A,T": "res://assets/Elementos Personagem/bocas/1.png",
		"T,A": "res://assets/Elementos Personagem/bocas/2.png",
		"C,G": "res://assets/Elementos Personagem/bocas/3.png",
		"G,C": "res://assets/Elementos Personagem/bocas/4.png"
	},
}
