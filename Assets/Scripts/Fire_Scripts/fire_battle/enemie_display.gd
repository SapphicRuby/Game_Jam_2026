
extends Node2D

var sprite: Sprite2D
var character: BattleCharacter

var is_targeted: bool = false

func _ready() -> void:
	sprite = get_node_or_null("Sprite2D") as Sprite2D

	if sprite == null:
		push_error("EnemyDisplay is missing its Sprite2D child!")


func setup(enemy: BattleCharacter, texture: Texture2D) -> void:
	character = enemy

	# Find Sprite2D even if setup() is called before _ready().
	if sprite == null:
		sprite = get_node_or_null("Sprite2D") as Sprite2D

	if sprite == null:
		push_error("Cannot setup enemy: Sprite2D was not found.")
		return

	sprite.texture = texture
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST


func refresh() -> void:
	if character == null:
		return

	visible = character.is_alive()

func set_targeted(value: bool) -> void:
	is_targeted = value
	
	if sprite:
		sprite.modulate = Color.YELLOW if value else Color.WHITE
