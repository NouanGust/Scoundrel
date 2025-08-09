extends Node

@onready var deck_label: RichTextLabel = $"../Deck_label"
@onready var hand_label: RichTextLabel = $"../Hand_label"
@onready var table_label: RichTextLabel = $"../Table_label"

@onready var area_mesa: Area2D = $"../Mesa"

@onready var player_hand: Area2D = $"../Player_hand"


@export var card_base:PackedScene 

var deck:Array[Carta] = []
var naipes:Array[String] = ["Copas", "Espadas", "Ouros", "Paus"]
var valores_cartas:Array[int] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]

var mesa:Array[Carta] = []
var table_avl_space: int = 4

func _ready() -> void:
	create_deck()
	shuffle_deck()
	#deck_label.text = str(deck.size())

func _process(delta: float) -> void:
	deck_label.text = str(deck.size())
func create_deck() -> void:
	deck.clear()
	for naipe in naipes:
		for valor in valores_cartas:
			var carta:Resource = Carta.new()
			carta.naipe = naipe
			carta.valor = valor
			deck.append(carta)
	print("-----Deck criado------")
	pretty_print_deck()

func shuffle_deck() -> void:
	deck.shuffle()
	print("----Deck embaralhado----")
	pretty_print_deck()




func pretty_print_deck() -> void:
	for carta in deck:
		if carta.valor == 11:
			print("Valete de %s" %[carta.naipe])
		elif carta.valor == 12:
			print("Rainha %s" %[carta.naipe])
		elif carta.valor == 13:
			print("Rei %s" %[carta.naipe])
		else:
			print("Carta com valor: %s e de naipe %s " %[carta.valor, carta.naipe])


#func start_turn(table_spaces:int) -> Carta:
	#var new_card: Carta
	#if table_spaces < 5:
		#new_card = deck.pop_front()
	#
	#return new_card
	#

func get_card() -> Carta:
	var new_card: Carta = deck.pop_front()
	return new_card


func _start_game() -> void:
	var table_card: Carta
	while table_avl_space > mesa.size():
		table_card = get_card()
		mesa.append(table_card)
	print("----Mesa----")
	print(mesa)
	for card in mesa:
		var card_inst:Node2D = card_base.instantiate()
		var card_index = get_index()
		area_mesa.add_child(card_inst)
		card_inst.set_card(card)


func draw_card() -> void:
	var drawn_card = get_card()
	player_hand.add_child(drawn_card)
