@tool
class_name Hand extends Node2D

signal card_activated(card : UsuableCard)

@export var hand_radius: int = 1000
@export var card_angle: float = -90
@export var angle_limit: float = 25
@export var max_card_spread_angle: float = 5

@onready var test_card = $TestCard
@onready var collision_shape : CollisionShape2D = $DebugShape

var hand : Array = []
var touched : Array = []
var current_selected_card_index : int = -1

func empty_hand():
	current_selected_card_index = -1
	for card in hand:
		card.queue_free()
	hand = []
	touched = []

func add_card(card: Node2D):

	hand.push_back(card)
	add_child(card)

	card.mouse_entered.connect(_handle_card_touched)
	card.mouse_exited.connect(_handle_card_untouched)

	reposition_cards()


func remove_card(index: int) -> Node2D:
	var removing_card = hand[index]

	hand.remove_at(index)
	touched.remove_at(touched.find(removing_card))
	remove_child(removing_card)
	
	reposition_cards()

	return removing_card

func remove_card_by_entity(card: Node2D):
	var remove_index = hand.find(card)
	remove_card(remove_index)


func reposition_cards():

	if hand.size() == 0:
		return

	var card_spread = min(angle_limit / hand.size(), max_card_spread_angle)

	var current_angle = -(card_spread * (hand.size() - 1)) / 2 - 90

	for card in hand:

		# get_parent() 제거
		card.set_position(get_card_position(current_angle))
		card.set_rotation(deg_to_rad(current_angle + 90))

		current_angle += card_spread


func get_card_position(angle_in_deg: float) -> Vector2:

	var x: float = hand_radius * cos(deg_to_rad(angle_in_deg))
	var y: float = hand_radius * sin(deg_to_rad(angle_in_deg))

	return Vector2(int(x), int(y))


func _handle_card_touched(card):
	touched.push_back(card)


func _handle_card_untouched(card):
	touched.remove_at(touched.find(card))


func _ready() -> void:
	pass
	
func _input(event):
	if event.is_action_pressed("mouse_click") && current_selected_card_index >= 0:
		var card = hand[current_selected_card_index]
		card_activated.emit(card)
		current_selected_card_index = -1


func _process(delta: float) -> void:

	# 먼저 전부 원래 색으로
	for card in hand:
		current_selected_card_index = -1
		card.unhighlight()
	
	if !touched.is_empty():
		var highest_touched_index: int = -1
		
		for touched_card in touched:
			highest_touched_index = max(highest_touched_index, hand.find(touched_card))
		
		if highest_touched_index >= 0 && highest_touched_index < hand.size():
			hand[highest_touched_index].highlight()
			current_selected_card_index = highest_touched_index




	# DebugShape 반지름 갱신
	if (collision_shape.shape as CircleShape2D).radius != hand_radius:
		(collision_shape.shape as CircleShape2D).set_radius(hand_radius)

	# 테스트 카드 위치
	test_card.set_position(get_card_position(card_angle))
	test_card.set_rotation(deg_to_rad(card_angle + 90))
