extends Node


const ENEMY_DISPLAY_SCENE = preload(
    "res://Game_Jam_2026/Assets/Scenes/Fire_Scenes/fire_battle/enemie_display.tscn"
)

const BATTLE_BACKGROUND = preload(
    "res://Game_Jam_2026/Assets/Fire_Assets/fire_backgrounds/Fire_Background.png"
)

const KING_TEXTURE = preload(
    "res://Game_Jam_2026/Assets/Fire_Assets/fire_characters/King.png"
)

const GUARD_1_TEXTURE = preload(
    "res://Game_Jam_2026/Assets/Fire_Assets/fire_characters/Kings_Guard_1.png"
)

const GUARD_2_TEXTURE = preload(
    "res://Game_Jam_2026/Assets/Fire_Assets/fire_characters/Kings_Guard_2.png"
)

@onready var enemy_container: Node2D = $"../EnemyContainer"
@onready var battle_background: Sprite2D = $"../BattleBackground"

var enemy_displays: Dictionary = {}


var party: Array[BattleCharacter] = []
var enemies: Array[BattleCharacter] = []

var turn_queue: Array[BattleCharacter] = []
var current_turn_index: int = 0

var current_character: BattleCharacter
var last_message: String = ""

var selected_enemy: BattleCharacter = null

func _ready() -> void:
	create_test_battle()


func create_test_battle() -> void:
	
	# Create heroes
	var knight = create_character(
		"Knight", 120, 20, 8, 10, true
	)
	
	var mage = create_character(
		"Mage", 75, 25, 3, 15, true
	)
	
	var healer = create_character(
		"Healer", 90, 35, 5, 8, true
	)
	
	# Create enemies
	var king = create_character(
		"King", 150, 18, 8, 12, false
	)
	
	var guard_1 = create_character(
		"King Guard 1", 90, 14, 5, 10, false
	)
	
	var guard_2 = create_character(
		"King Guard 2", 90, 14, 5, 10, false
	)
	
	# Add characters to their teams
	party = [knight, mage, healer]
	enemies = [king, guard_1, guard_2]
	
	setup_battle_visuals()
	
	start_battle()


func create_character(
	character_name: String,
	hp: int,
	atk: int,
	def: int,
	spd: int,
	player: bool
) -> BattleCharacter:

	var character = BattleCharacter.new()
	
	character.character_name = character_name
	character.max_hp = hp
	character.current_hp = hp
	character.attack = atk
	character.defense = def
	character.speed = spd
	character.is_player = player
	
	return character


func start_battle() -> void:
	last_message = "Battle started!"
	
	turn_queue = party + enemies
	
	turn_queue.sort_custom(func(a, b):return a.speed > b.speed)
	
	current_turn_index = 0
	next_turn()


func next_turn() -> void:
	
	if check_battle_end():
		return
	
	while current_turn_index < turn_queue.size():
		
		var character = turn_queue[current_turn_index]
		
		if character.is_alive():
			current_character = character
			
			if character.is_player:
				last_message = character.character_name + "'s turn!"
				return
			else:
				enemy_turn(character)
				return
		
		current_turn_index += 1
	
	# Start another round.
	turn_queue = party + enemies
	
	turn_queue = turn_queue.filter(
		func(character):return character.is_alive())
	
	turn_queue.sort_custom(
		func(a, b):return a.speed > b.speed)
	
	current_turn_index = 0
	next_turn()


func player_attack(target: BattleCharacter) -> void:
	
	if current_character == null:
		return
	
	if not current_character.is_player:
		return
	
	if not target.is_alive() or not enemies.has(target):
		return
	
	var damage = target.take_damage(current_character.attack)
	refresh_enemy_visuals()
	last_message = current_character.character_name \
		+ " attacked " + target.character_name \
		+ " for " + str(damage) + " damage!"
	
	finish_player_turn()


func player_defend() -> void:
	
	if current_character == null:
		return
	
	if not current_character.is_player:
		return
	
	current_character.is_defending = true
	
	last_message = current_character.character_name \
		+ " is defending!"
	
	finish_player_turn()


func player_cast_fire(target: BattleCharacter) -> void:
	
	if current_character == null:
		return
	
	if not current_character.is_player:
		return
	
	if not target.is_alive() or not enemies.has(target):
		return
	
	if current_character.current_mp < 5:
		last_message = "Not enough MP!"
		return
	
	current_character.current_mp -= 5
	
	var damage = target.take_damage(30)
	refresh_enemy_visuals()
	
	last_message = current_character.character_name \
		+ " cast Fire on " + target.character_name \
		+ " for " + str(damage) + " damage!"
	
	finish_player_turn()


func player_use_potion(target: BattleCharacter) -> void:
	
	if current_character == null:
		return
	
	if not current_character.is_player:
		return
	
	if not target.is_alive() or not party.has(target):
		return
	
	var healed = target.heal(30)
	
	last_message = target.character_name \
		+ " recovered " + str(healed) + " HP!"
	
	finish_player_turn()


func finish_player_turn() -> void:
	if check_battle_end():
		return
	
	current_turn_index += 1
	next_turn()


func enemy_turn(enemy: BattleCharacter) -> void:
	var targets: Array[BattleCharacter] = []
	
	for character in party:
		if character.is_alive():
			targets.append(character)
	
	if targets.is_empty():
		check_battle_end()
		return
	
	var target = targets.pick_random()
	var damage = target.take_damage(enemy.attack)
	
	last_message = enemy.character_name \
		+ " attacked " + target.character_name \
		+ " for " + str(damage) + " damage!"
	
	current_turn_index += 1
	next_turn()


func check_battle_end() -> bool:
	
	var party_alive = false
	var enemies_alive = false
	
	for character in party:
		if character.is_alive():
			party_alive = true
	
	for character in enemies:
		if character.is_alive():
			enemies_alive = true
	
	if not enemies_alive:
		last_message = "Victory!"
		current_character = null
		return true
	
	if not party_alive:
		last_message = "Defeat!"
		current_character = null
		return true
	
	return false


func setup_battle_visuals() -> void:
	
	battle_background.texture = BATTLE_BACKGROUND
	
	battle_background.position = Vector2(576, 324)
	
	var textures = [
		KING_TEXTURE,
		GUARD_1_TEXTURE,
		GUARD_2_TEXTURE
	]
	
	
	var positions = [
	Vector2(200, 150), # King - center
	Vector2(0, 220), # Guard 1 - left
	Vector2(400, 220)  # Guard 2 - right
	]
	
	for i in range(enemies.size()):
		
		var display = ENEMY_DISPLAY_SCENE.instantiate()
		
		enemy_container.add_child(display)
		
		display.position = positions[i]
		
		display.setup(enemies[i], textures[i])
		
		enemy_displays[enemies[i]] = display


func refresh_enemy_visuals() -> void:
	
	for enemy in enemies:
		
		if enemy_displays.has(enemy):
			
			enemy_displays[enemy].refresh()


func select_enemy(target: BattleCharacter) -> void:
	
	selected_enemy = target
	
	for enemy in enemies:
		if enemy_displays.has(enemy):
			enemy_displays[enemy].set_targeted(
			enemy == selected_enemy
			)
