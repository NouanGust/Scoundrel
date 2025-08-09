extends Node2D

@export var card_resource: Resource

@onready var value_label: Label
@onready var naipe_label: Label 


func _ready() -> void:
	card_resource.changed.connect(on_card_changed)
	value_label = $Value_label
	naipe_label = $Naipe_label

func set_card(card:Carta) ->void:
	var new_card:= card
	card_resource = new_card
	on_card_changed()

func on_card_changed() -> void:
	value_label.text = str(card_resource.valor)
	naipe_label.text = card_resource.naipe
