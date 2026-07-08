extends Area2D

@onready var gm = get_node("/root/GameManager")

var player_near: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_near = true
		body.set_near_interactable(self)
		_refresh_hint()

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_near = false
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func _refresh_hint() -> void:
	if gm.breached:
		get_tree().call_group("hud", "hide_interact_hint")
	elif gm.specimen_fed:
		get_tree().call_group("hud", "show_interact_hint", "☢️  [E] PRESS THE BUTTON")
	else:
		get_tree().call_group("hud", "show_interact_hint", "🔒 Feed the specimen first")

func interact(_player: Node) -> void:
	if gm.breached or not gm.specimen_fed:
		return
	get_tree().call_group("hud", "hide_interact_hint")
	get_tree().call_group("hud", "show_message", "⚠ CONTAINMENT BREACH ⚠")
	_shake_room()
	get_tree().call_group("entity1", "activate")
	gm.trigger_breach()

func _shake_room() -> void:
	var room := get_tree().current_scene
	var original_pos: Vector2 = room.position
	var shake := create_tween()
	for i in range(20):
		var offset := Vector2(randf_range(-12, 12), randf_range(-12, 12))
		shake.tween_property(room, "position", original_pos + offset, 0.05)
	shake.tween_property(room, "position", original_pos, 0.05)
