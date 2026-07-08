extends Area2D

@onready var gm = get_node("/root/GameManager")

var player_near: bool = false
var last_hint: String = ""

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	gm.ingredient_collected.connect(_on_ingredient_collected)

func _on_ingredient_collected(_item_name: String) -> void:
	if player_near:
		_refresh_hint()

func _get_hint() -> String:
	if gm.specimen_fed:
		return ""
	if gm.has_all_ingredients():
		return "🧪  [E] Feed Specimen"
	return "Deposit ingredients (%d/5)" % gm.ingredients_collected.size()

func _refresh_hint() -> void:
	var hint := _get_hint()
	if hint == last_hint:
		return
	last_hint = hint
	if hint == "":
		get_tree().call_group("hud", "hide_interact_hint")
	else:
		get_tree().call_group("hud", "show_interact_hint", hint)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_near = true
		body.set_near_interactable(self)
		last_hint = ""
		_refresh_hint()

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_near = false
		get_tree().call_group("hud", "hide_interact_hint")
		body.clear_near_interactable(self)

func interact(_player: Node) -> void:
	if gm.specimen_fed:
		return
	if gm.has_all_ingredients():
		gm.feed_specimen()
		get_tree().call_group("hud", "show_message", "Specimen fed. The button is live.")
		_refresh_hint()
	else:
		var missing: int = 5 - gm.ingredients_collected.size()
		get_tree().call_group("hud", "show_message", "Missing %d ingredient(s)." % missing)
