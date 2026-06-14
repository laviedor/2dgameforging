@tool
class_name Character extends Node2D

@export var max_health : int = 10
@export var health : int = 10

@export var mana : int = 3
@export var current_mana_cap : int = 3
@export var base_mana : int = 3
@export var armor: int = 0
@export var base_armor: int = 0
@export var attack: int = 0
@export var base_attack: int = 0

func set_health_value(_health:int, _max_helath:int) :
	max_health = _max_helath
	health = _health
	#update_health_bar()
	
	
func update_health_bar():
	if ($HealthBar as ProgressBar).max_value != max_health:
		($HealthBar as ProgressBar).max_value = max_health
	if ($HealthBar as ProgressBar).value != health:
		($HealthBar as ProgressBar).value = health

func update_armor_icon():
	$"Armor".visible = armor > 0
	$"Armor/Label".set_text(str(armor))
	
func update_attack_icon():
	$"Attack".visible = attack > 0
	$"Attack/Label".set_text(str(attack))

func spend_mana(amount: int):
	mana -= amount
	
func take_damage(amount: int):
	print("현재 armor:", armor)
	var blocked = min(armor, amount)
	armor -= blocked
	
	
	var damage = amount - blocked

	health -= damage

	health = max(health, 0)
	
	
	#var damage = amount - armor
	#if damage < 0 :
		#damage = 0
	#health -= damage
	
	

func add_armor(amount: int):
	armor += amount
	
func start_turn():
	armor = 0
	attack = 0
	mana = current_mana_cap
	
func reset():
	health = max_health
	mana = base_mana
	armor = base_armor
	attack = base_attack
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_health_bar()
	update_armor_icon()
	update_attack_icon()
