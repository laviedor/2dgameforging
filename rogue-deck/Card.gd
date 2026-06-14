@tool
class_name Card extends Node2D

signal mouse_entered(card: Card)
signal mouse_exited(card: Card)

@export var card_name : String = "Card Name"
@export var  card_description : String = " Card Description"
@export var card_cost : int = 1
@export var card_image : Sprite2D

@onready var cost_lbl : Label = $CostDisplay/CostLbl
@onready var name_lbl : Label = $CardName/NameLbl
@onready var description_lbl : Label = $CardDescription
@onready var base_sprite: Sprite2D = $BaseCardSprite



func _ready():
	set_card_value(card_cost, card_name, card_description)
	

func set_card_value(_cost: int, _name: String, _description : String):
	card_name = _name
	card_cost = _cost
	card_description = _description
	
	_update_graphics()
	#
	#cost_lbl.set_text(str(_cost))
	#name_lbl.set_text(_name)
	#description_lbl.set_text(_description)
	#
func _update_graphics():
	if cost_lbl.get_text() != str(card_cost):
		cost_lbl.set_text(str(card_cost))
	if name_lbl.get_text() != str(card_name):
		name_lbl.set_text(card_name)
	if description_lbl.get_text() != str(card_description):
		description_lbl.set_text(card_description)
		
func highlight():
	base_sprite.set_modulate(Color(1, 0.5, 0.1, 1))
	#print("하이라이트 실행")

func unhighlight():
	base_sprite.set_modulate(Color(1, 1, 1, 1))

func activate():
	pass

func _process(delta: float) -> void:
	_update_graphics()

func _on_area_2d_mouse_entered() -> void:
	mouse_entered.emit(self)
	


func _on_area_2d_mouse_exited() -> void:
	mouse_exited.emit(self)
