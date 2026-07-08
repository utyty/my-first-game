extends Area2D

var player_in_spot: Node = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		var hint = "🫥  [E] Hide" if player_in_spot == null else "🫥  [E] Come out"
		get_tree().call_group("hud", "show_interact_hint", hint)
		body.set_near_interactable(self)

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		if player_in_spot == body:
			body.unhide()
			player_in_spot = null
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(player: Node) -> void:
	if player_in_spot == null:
		player_in_spot = player
		player.hide_in_spot()
		get_tree().call_group("hud", "show_interact_hint", "🫥  [E] Come out")
	else:
		player_in_spot = null
		player.unhide()
		get_tree().call_group("hud", "show_interact_hint", "🫥  [E] Hide")
