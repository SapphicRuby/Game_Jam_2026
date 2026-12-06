class_name BattleCharacter
extends RefCounted

var character_name: String = "Character"

var max_hp: int = 100
var current_hp: int = 100

var max_mp: int = 30
var current_mp: int = 30

var attack: int = 15
var defense: int = 5
var speed: int = 10

var is_player: bool = true

var is_defending: bool = false

func is_alive() -> bool:
	return current_hp > 0


func take_damage(amount: int) -> int:
	var actual_damage = max(1, amount - defense)
	
	if is_defending:
		actual_damage = int(ceil(actual_damage / 2.0))
		is_defending = false
	
	current_hp = max(0, current_hp - actual_damage)
	
	return actual_damage


func heal(amount: int) -> int:
	var old_hp = current_hp
	
	current_hp = min(max_hp, current_hp + amount)
	
	return current_hp - old_hp
