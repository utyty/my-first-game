extends Node2D

func _ready() -> void:
	var gm = get_node("/root/GameManager")

	await get_tree().process_frame
	var player = get_tree().get_first_node_in_group("player")
	if player:
		if not player.sanity_changed.is_connected(_update_hud_sanity):
			player.sanity_changed.connect(_update_hud_sanity)
		_update_hud_sanity(player.sanity)
		get_tree().call_group("hud", "update_health", player.health)
		# Reposition player if entering from the right
		if gm.spawn_on_right:
			player.global_position.x = 1100
	gm.spawn_on_right = false

	# Always fade in from black (covers both first load and transitions)
	var fade = ColorRect.new()
	fade.color = Color(0, 0, 0, 1)
	fade.anchors_preset = 15
	fade.anchor_right = 1.0
	fade.anchor_bottom = 1.0
	fade.z_index = 100
	get_tree().root.add_child.call_deferred(fade)

	var tween = create_tween()
	tween.tween_property(fade, "color:a", 0.0, 0.4)
	tween.tween_callback(fade.queue_free)

	# Clean up any leftover fade from previous transition
	if gm.pending_fade != null and is_instance_valid(gm.pending_fade):
		gm.pending_fade.queue_free()
		gm.pending_fade = null

func _update_hud_sanity(value: float) -> void:
	get_tree().call_group("hud", "update_sanity", value)
