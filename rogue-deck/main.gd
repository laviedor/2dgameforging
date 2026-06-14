extends Node2D

@export var player_character: Character

@onready var game_control : GameController = $GameController

var enemy_character_state : int = 0

func restart_game():
	game_control.current_state = GameController.GameState.PLAYER_TURN
	$GameScreen/PlayerCharacter.reset()
	$GameScreen/EnemyCharacter.reset()
	$DeckHand.reset()
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func enemy_turn():
	if enemy_character_state == 0:
		$GameScreen/EnemyCharacter.add_armor(0)
		$GameScreen/EnemyCharacter.attack = 0

	elif enemy_character_state == 1:
		$GameScreen/EnemyCharacter.add_armor(1)
		$GameScreen/EnemyCharacter.attack = 2

	elif enemy_character_state == 2:
		$GameScreen/EnemyCharacter.add_armor(2)
		$GameScreen/EnemyCharacter.attack = 1

	# 실제 공격
	$GameScreen/PlayerCharacter.take_damage(
		$GameScreen/EnemyCharacter.attack
	)

	enemy_character_state = posmod(enemy_character_state + 1, 3)

	game_control.transition(GameController.GameState.PLAYER_TURN)

	$GameScreen/PlayerCharacter.start_turn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if $GameScreen/PlayerCharacter.health <= 0:
		game_control.transition(GameController.GameState.GAMEOVER)
	elif $GameScreen/EnemyCharacter.health <= 0:
		game_control.transition(GameController.GameState.VICTORY)
	
	$ManaAmount.set_text(str($GameScreen/PlayerCharacter.mana))
	
	#if game_control.current_state == GameController.GameState.ENEMY_TURN:
		#if enemy_character_state == 0:
			#$GameScreen/EnemyCharacter.add_armor(0)
			#$GameScreen/EnemyCharacter.attack = 3
			#$GameScreen/PlayerCharacter.take_damage(3)
		#elif enemy_character_state == 1:
			#$GameScreen/EnemyCharacter.add_armor(1)
			#$GameScreen/EnemyCharacter.attack = 2
			#$GameScreen/PlayerCharacter.take_damage(2)
		#elif enemy_character_state == 2:
			#$GameScreen/EnemyCharacter.add_armor(2)
			#$GameScreen/EnemyCharacter.attack = 1
			#$GameScreen/PlayerCharacter.take_damage(1)
			#
			#
		#enemy_character_state = posmod(enemy_character_state + 1, 3) 
		#game_control.transition(GameController.GameState.PLAYER_TURN)
		#$GameScreen/PlayerCharacter.start_turn()
		
		
	if game_control.current_state == GameController.GameState.VICTORY:
		$CanvasLayer/VictoryOverlay.visible = true
	else:
		$CanvasLayer/VictoryOverlay.visible = false
		
	if game_control.current_state == GameController.GameState.GAMEOVER:
		$CanvasLayer/GameOverOverlay.visible = true
	else:
		$CanvasLayer/GameOverOverlay.visible = false


func _input(event):
	if event.is_action("restart"):
		restart_game()


func _on_deck_hand_card_activated(card: UsuableCard) -> void:
	var card_cost : int = card.get_cost()
	
	if card_cost <= $GameScreen/PlayerCharacter.mana:
		card.activate({
			"caster" : $GameScreen/PlayerCharacter,
			"targets": [$GameScreen/EnemyCharacter]
		})
		$DeckHand.remove_card(card)
		card.queue_free()
	else:
		pass
	


func _on_inflict_one_button_pressed() -> void:
	player_character.take_damage(1)
	

func _on_inflict_three_button_pressed() -> void:
	player_character.take_damage(3)


func _on_end_turn_pressed() -> void:
	if game_control.current_state == GameController.GameState.PLAYER_TURN:
		game_control.transition(GameController.GameState.ENEMY_TURN)
		$GameScreen/EnemyCharacter.start_turn() 
		enemy_turn()
		
