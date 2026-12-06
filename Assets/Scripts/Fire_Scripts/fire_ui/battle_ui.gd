
extends Control

@onready var manager = get_parent().get_node("BattleManager")

var message_label: Label
var party_label: Label
var enemy_label: Label
var menu_container: VBoxContainer


func _ready() -> void:
	build_ui()
	refresh_ui()
	show_commands()


func build_ui() -> void:
	
	var background = ColorRect.new()
	background.color = Color("#20263b")
	background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)
	add_child(background)
	
	var layout = VBoxContainer.new()
	layout.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)
	layout.add_theme_constant_override("separation", 15)
	layout.add_theme_constant_override("margin_left", 25)
	add_child(layout)
	
	message_label = Label.new()
	message_label.text = "Battle started!"
	message_label.add_theme_font_size_override("font_size", 24)
	layout.add_child(message_label)
	
	party_label = Label.new()
	party_label.add_theme_font_size_override("font_size", 18)
	layout.add_child(party_label)
	
	enemy_label = Label.new()
	enemy_label.add_theme_font_size_override("font_size", 18)
	layout.add_child(enemy_label)
	
	menu_container = VBoxContainer.new()
	layout.add_child(menu_container)


func refresh_ui() -> void:
	
	party_label.text = "HEROES\n"
	
	for character in manager.party:
		party_label.text += character.character_name \
			+ "  HP: " + str(character.current_hp) \
			+ "/" + str(character.max_hp) \
			+ "  MP: " + str(character.current_mp) + "\n"
	
	enemy_label.text = "ENEMIES\n"
	
	for enemy in manager.enemies:
		enemy_label.text += enemy.character_name \
			+ "  HP: " + str(enemy.current_hp) \
			+ "/" + str(enemy.max_hp) + "\n"


func clear_menu() -> void:
	
	for child in menu_container.get_children():
		child.queue_free()


func add_button(button_text: String, callback: Callable) -> void:
	
	var button = Button.new()
	button.text = button_text
	button.custom_minimum_size = Vector2(220, 45)
	button.pressed.connect(callback)
	
	menu_container.add_child(button)


func show_commands() -> void:
	
	clear_menu()
	refresh_ui()
	
	message_label.text = manager.last_message
	
	if manager.current_character == null:
		return
	
	if not manager.current_character.is_player:
		return
	
	add_button("Fight", show_enemy_targets)
	add_button("Magic", show_magic)
	add_button("Item", show_items)
	add_button("Defend", defend)


func show_enemy_targets() -> void:
	
	clear_menu()
	
	message_label.text = "Choose an enemy!"
	
	for enemy in manager.enemies:
		if not enemy.is_alive():
			continue
		
		add_button(enemy.character_name,func():
			manager.select_enemy(enemy)
			manager.player_attack(enemy)
			after_action()
			)
	
	add_button("Back", show_commands)


func show_magic() -> void:
	
	clear_menu()
	
	message_label.text = "Choose a spell!"
	
	add_button("Fire - 5 MP", func():
		show_magic_targets()
		)
	
	add_button("Back", show_commands)


func show_magic_targets() -> void:
	
	clear_menu()
	
	message_label.text = "Choose a target!"
	
	for enemy in manager.enemies:
		if not enemy.is_alive():
			continue
		
		add_button(
			enemy.character_name,
			func():
				manager.select_enemy(enemy)
				manager.player_cast_fire(enemy)
				after_action()
		)
	
	add_button("Back", show_magic)


func show_items() -> void:
	
	clear_menu()
	
	message_label.text = "Choose a party member!"
	
	for character in manager.party:
		if not character.is_alive():
			continue
		
		add_button(
			character.character_name,
			func():
				manager.player_use_potion(character)
				after_action()
		)
	
	add_button("Back", show_commands)


func defend() -> void:
	
	manager.player_defend()
	after_action()


func after_action() -> void:
	
	refresh_ui()
	message_label.text = manager.last_message
	
	if manager.current_character == null:
		clear_menu()
		return
	
	if manager.current_character.is_player:
		show_commands()
	else:
		clear_menu()
