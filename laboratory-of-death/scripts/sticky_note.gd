extends Area2D

@export var note_text: String = "..."
@export var note_id: String = "note1"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "show_interact_hint", "📝  [E] Read note")
		body.set_near_interactable(self)

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(_player: Node) -> void:
	get_tree().call_group("hud", "show_note", note_text)
