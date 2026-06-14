class_name UsuableCard extends Node2D

signal mouse_entered(card: Card)
signal mouse_exited(card: Card)


@export var action : Node2D

#func _ready() -> void:
	#$Card.mouse_entered.connect(_on_card_mouse_entered)
	#$Card.mouse_exited.connect(_on_card_mouse_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func highlight():
	$Card.highlight()

func unhighlight():
	$Card.unhighlight()


func get_cost()-> int:
	return $Card.card_cost

func _on_card_mouse_entered(card: Card) -> void:
	mouse_entered.emit(self)


func _on_card_mouse_exited(card: Card) -> void:
	mouse_exited.emit(self)


func activate(game_state: Dictionary):
	action.activate(game_state)
