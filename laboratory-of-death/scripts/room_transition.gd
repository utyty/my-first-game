extends Node

@export var next_scene: String = ""
@export var prev_scene: String = ""
@export var next_room_name: String = ""
@export var prev_room_name: String = ""
@export var required_keycard: String = ""

var transitioning: bool = false

func _process(_delta: float) -> void:
	if transitioning:
		return
	var player = get_tree().get_first_node_in_group("player")
	if player == null:
		return
	if next_scene != "" and player.global_position.x > 1230:
		if required_keycard != "" and not get_node("/root/GameManager").has_keycard(required_keycard):
			get_tree().call_group("hud", "show_message", "🔒 Locked. Need %s key card." % required_keycard.capitalize())
			player.global_position.x = 1220
			return
		_trigger(next_scene, next_room_name, true)
	elif prev_scene != "" and player.global_position.x < 50:
		_trigger(prev_scene, prev_room_name, false)

func _trigger(scene: String, room: String, going_right: bool) -> void:
	transitioning = true
	var player = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
		player.velocity = Vector2.ZERO

	# Fade to black
	var fade = ColorRect.new()
	fade.color = Color(0, 0, 0, 0)
	fade.anchors_preset = 15
	fade.anchor_right = 1.0
	fade.anchor_bottom = 1.0
	fade.z_index = 100
	get_tree().root.add_child.call_deferred(fade)

	var tween = get_tree().create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.3)
	tween.tween_callback(func():
		var gm = get_node("/root/GameManager")
		gm.spawn_on_right = not going_right
		gm.pending_fade = fade
		gm.change_room(scene, room)
	)
