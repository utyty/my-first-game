extends Area2D

@export var ingredient_name: String = "Item"
@export var emoji: String = "🧪"

@onready var label = $Label

func _ready() -> void:
	if get_node("/root/GameManager").ingredients_ever_collected.has(ingredient_name):
		queue_free()
		return
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if label:
		label.text = emoji
		label.add_theme_font_size_override("font_size", 40)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "show_interact_hint", "%s  [E] Pick up %s" % [emoji, ingredient_name])
		body.set_near_interactable(self)

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(_player: Node) -> void:
	get_node("/root/GameManager").collect_ingredient(ingredient_name)
	get_tree().call_group("hud", "hide_interact_hint")
	queue_free()
