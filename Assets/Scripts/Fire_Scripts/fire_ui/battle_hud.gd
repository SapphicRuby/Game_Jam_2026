
extends Control

@onready var manager = get_parent().get_node("BattleManager")

var main_layout: VBoxContainer
var message_panel: PanelContainer
var message_label: Label

var party_panel: PanelContainer
var party_container: VBoxContainer

var command_panel: PanelContainer
var command_container: VBoxContainer

var target_panel: PanelContainer
var target_container: VBoxContainer

var selected_command: String = ""


func _ready() -> void:
	build_hud()
	refresh_hud()
	show_commands()


func create_panel() -> PanelContainer:
	var panel = PanelContainer.new()
	
	panel.add_theme_stylebox_override(
		"panel",
		create_panel_style()
	)
	
	return panel


func create_panel_style() -> StyleBoxFlat:
	var style = StyleBoxFlat.new()
	
	style.bg_color = Color("#172B55")
	style.border_color = Color("#A8C9F5")
	
	style.set_border_width_all(3)
	style.set_corner_radius_all(3)
	
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	
	return style


func create_label(text_value: String, font_size: int = 18) -> Label:
	var label = Label.new()
	
	label.text = text_value
	label.add_theme_font_size_override(
		"font_size",
		font_size
	)
	
	label.add_theme_color_override(
		"font_color",
		Color.WHITE
	)
	
	return label


func build_hud() -> void:
	
	main_layout = VBoxContainer.new()
	
	main_layout.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)
	
	main_layout.add_theme_constant_override(
		"separation", 8
	)
	
	main_layout.mouse_filter = Control.MOUSE_FILTER_PASS
	
	add_child(main_layout)
	
	# Message window
	
	message_panel = create_panel()
	message_panel.custom_minimum_size = Vector2(0, 65)
	
	message_label = create_label(
		"Battle started!",
		20
	)
	
	message_panel.add_child(message_label)
	main_layout.add_child(message_panel)
	
	# Spacer pushes the party and commands toward the bottom
	
	var spacer = Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	
	main_layout.add_child(spacer)
	
	# Party status window
	
	party_panel = create_panel()
	
	party_container = VBoxContainer.new()
	party_panel.add_child(party_container)
	
	main_layout.add_child(party_panel)
	
	# Bottom section
	
	var bottom_layout = HBoxContainer.new()
	bottom_layout.add_theme_constant_override(
		"separation", 8
	)
	
	main_layout.add_child(bottom_layout)
	
	# Command window
	
	command_panel = create_panel()
	
	command_container = VBoxContainer.new()
	command_panel.add_child(command_container)
	
	command_panel.custom_minimum_size = Vector2(240, 180)
	
	bottom_layout.add_child(command_panel)
	
	# Target window
	
	target_panel = create_panel()
	
	target_container = VBoxContainer.new()
	target_panel.add_child(target_container)
	
	target_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	
	bottom_layout.add_child(target_panel)


func refresh_hud() -> void:
	
	# Update party information
	
	for child in party_container.get_children():
		child.queue_free()
	
	for character in manager.party:
	
		var character_row = HBoxContainer.new()
		
		var name_label = create_label(
			character.character_name,
			18
		)
		
		name_label.custom_minimum_size.x = 120
		
		character_row.add_child(name_label)
		
		var hp_label = create_label(
			"HP %d/%d" % [
				character.current_hp,
				character.max_hp
			],
			16
		)
		
		character_row.add_child(hp_label)
		
		var mp_label = create_label(
			"MP %d/%d" % [
				character.current_mp,
				character.max_mp
			],
			16
		)
		
		character_row.add_child(mp_label)
		
		party_container.add_child(character_row)
	
	# Update battle message
	
	message_label.text = manager.last_message


func clear_commands() -> void:
	
	for child in command_container.get_children():
		child.queue_free()


func clear_targets() -> void:
	
	for child in target_container.get_children():
		child.queue_free()


func add_command(text_value: String, callback: Callable) -> void:
	
	var button = Button.new()
	
	button.text = text_value
	button.custom_minimum_size = Vector2(200, 38)
	
	button.add_theme_font_size_override(
		"font_size", 18
	)
	
	button.pressed.connect(callback)
	
	command_container.add_child(button)


func show_commands() -> void:
	
	clear_commands()
	clear_targets()
	
	refresh_hud()
	
	target_panel.visible = false
	
	if manager.current_character == null:
		return
	
	if not manager.current_character.is_player:
		return
	
	target_panel.visible = true
	
	add_command("Fight", show_enemy_targets)
	add_command("Magic", show_magic)
	add_command("Item", show_items)
	add_command("Defend", defend)


func show_enemy_targets() -> void:
	
	clear_commands()
	clear_targets()
	
	selected_command = "Fight"
	
	target_panel.visible = true
	
	target_container.add_child(
		create_label("SELECT ENEMY", 18)
	)
	
	for enemy in manager.enemies:
		
		if not enemy.is_alive():
			continue
		
		add_target_button(enemy, "Fight")
	
	
	add_command("Back", show_commands)


func add_target_button(
	target: BattleCharacter,
	action: String
) -> void:

	var button = Button.new()
	
	button.text = target.character_name
	
	button.custom_minimum_size = Vector2(180, 38)
	
	button.pressed.connect(
		func():
			if action == "Fight":
				manager.select_enemy(target)
				manager.player_attack(target)
			
			elif action == "Fire":
				manager.select_enemy(target)
				manager.player_cast_fire(target)
			
			after_action()
	)
	
	target_container.add_child(button)


func show_magic() -> void:
	
	clear_commands()
	clear_targets()
	
	add_command("Fire (5 MP)", show_magic_targets)
	
	add_command("Back", show_commands)


func show_magic_targets() -> void:
	
	clear_targets()
	
	target_container.add_child(
		create_label("SELECT TARGET", 18)
	)
	
	for enemy in manager.enemies:
	
		if enemy.is_alive():
			add_target_button(enemy, "Fire")


func show_items() -> void:
	
	clear_commands()
	clear_targets()
	
	target_container.add_child(
		create_label("SELECT ALLY", 18)
	)
	
	for character in manager.party:
	
		if not character.is_alive():
			continue
		
		var button = Button.new()
		
		button.text = character.character_name
		
		button.pressed.connect(
			func():
				manager.player_use_potion(character)
				after_action()
		)
		
		target_container.add_child(button)
	
	add_command("Back", show_commands)


func defend() -> void:
	
	manager.player_defend()
	after_action()


func after_action() -> void:
	
	refresh_hud()
	
	if manager.current_character == null:
		clear_commands()
		clear_targets()
		return
	
	if manager.current_character.is_player:
		show_commands()
		
	else:
		clear_commands()
		clear_targets()
