extends Area2D

@export var required_keycard: String = ""
@export var target_scene: String = "res://scenes/room2.tscn"
@export var target_room_name: String = "room2"
@export var is_locked: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		var gm = get_node("/root/GameManager")
		if required_keycard != "" and not gm.has_keycard(required_keycard):
			get_tree().call_group("hud", "show_message", "🔒  Locked. Need %s key card." % required_keycard.capitalize())
			return
		gm.change_room(target_scene, target_room_name)

func _on_body_exited(body: Node) -> void:
	pass

func interact(_player: Node) -> void:
	pass
