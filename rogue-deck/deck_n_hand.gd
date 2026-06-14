extends Node2D

signal card_activated(card: UsuableCard)

@onready var attack_card_scene : PackedScene = preload("res://Scenes/Cards/AttackCard.tscn")
@onready var defend_card_scene : PackedScene = preload("res://Scenes/Cards/DefendCard.tscn")

@onready var hand: Hand = $Hand


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func reset():
	$Hand.empty_hand()
	
func remove_card(card: Node2D):
	$Hand.remove_card_by_entity(card)
	


func _on_button_pressed() -> void:
	var attack_card = attack_card_scene.instantiate()
	hand.add_card(attack_card)
	


func _on_button_2_pressed() -> void:
	var defend_card =defend_card_scene.instantiate()
	hand.add_card(defend_card)
	


func _on_hand_card_activated(card: UsuableCard) -> void:
	card_activated.emit(card)
