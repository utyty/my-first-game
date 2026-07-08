extends Area2D

@export var card_color: String = "red"
@export var emoji: String = "🔴"

@onready var label = $Label

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if label:
		label.text = emoji
		label.add_theme_font_size_override("font_size", 40)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "show_interact_hint", "%s  [E] Pick up %s Key Card" % [emoji, card_color.capitalize()])
		body.set_near_interactable(self)

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(_player: Node) -> void:
	get_node("/root/GameManager").collect_keycard(card_color)
	get_tree().call_group("hud", "show_message", "%s Key Card acquired." % card_color.capitalize())
	get_tree().call_group("hud", "hide_interact_hint")
	queue_free()
