extends Area2D

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	if get_node("/root/GameManager").has_weapon:
		queue_free()
		return
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	SpriteUtils.remove_white_background(sprite)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "show_interact_hint", "🔨  [E] Pick up Monster Shatter")
		body.set_near_interactable(self)

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(player: Node) -> void:
	get_node("/root/GameManager").has_weapon = true
	player.shatter_uses = 3
	get_tree().call_group("hud", "show_message", "Picked up the Monster Shatter!")
	get_tree().call_group("hud", "hide_interact_hint")
	queue_free()
