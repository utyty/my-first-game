extends Node

const BUTTON_VOICE := preload("res://assets/audio/audio_button.mp3")
const ALARM_SOUND := preload("res://assets/audio/alarm.mp3")
const ALARM_GAP := 1.0
const ENTITY1_FOLLOW_CHANCE := 0.6
const ENTITY1_ARRIVAL_DELAY := 4.0
const ENTITY1_MAX_HEALTH := 3

signal keycard_collected(color: String)
signal room_changed(room_name: String)
signal ingredient_collected(item_name: String)

var keycards_collected: Array[String] = []
var ingredients_collected: Array[String] = []
var ingredients_ever_collected: Array[String] = []
var current_room: String = "room1"
var spawn_on_right: bool = false
var pending_fade: ColorRect = null
var specimen_fed: bool = false
var breached: bool = false
var alarm_active: bool = false
var entity1_active: bool = false
var entity1_dead: bool = false
var entity1_health: int = ENTITY1_MAX_HEALTH
var entity1_pending_room: String = ""
var entity1_pending_spawn_right: bool = false
var has_weapon: bool = false

const ALL_INGREDIENTS = ["Edible Plushy", "Hamburger", "Growth Potion", "Good Potion", "Fighting Potion"]

func collect_keycard(color: String) -> void:
	if color not in keycards_collected:
		keycards_collected.append(color)
		emit_signal("keycard_collected", color)

func has_keycard(color: String) -> bool:
	return color in keycards_collected

func collect_ingredient(name: String) -> void:
	if name not in ingredients_collected:
		ingredients_collected.append(name)
		if name not in ingredients_ever_collected:
			ingredients_ever_collected.append(name)
		get_tree().call_group("hud", "show_message", "Picked up: %s" % name)
		get_tree().call_group("hud", "update_ingredients", ingredients_collected)
		emit_signal("ingredient_collected", name)

func has_all_ingredients() -> bool:
	return ingredients_collected.size() >= ALL_INGREDIENTS.size()

func feed_specimen() -> void:
	ingredients_collected.clear()
	specimen_fed = true

func trigger_breach() -> void:
	breached = true
	_run_breach_audio()

func kill_entity1() -> void:
	entity1_dead = true
	entity1_active = false
	alarm_active = false
	get_tree().call_group("hud", "set_alarm_tint", false)
	get_tree().call_group("hud", "hide_entity_health")

func reset_game() -> void:
	keycards_collected.clear()
	ingredients_collected.clear()
	ingredients_ever_collected.clear()
	specimen_fed = false
	breached = false
	alarm_active = false
	entity1_active = false
	entity1_dead = false
	entity1_health = ENTITY1_MAX_HEALTH
	entity1_pending_room = ""
	has_weapon = false
	spawn_on_right = false
	change_room("res://scenes/room1.tscn", "room1")

func change_room(scene_path: String, room_name: String) -> void:
	if entity1_active and not entity1_dead:
		if randf() < ENTITY1_FOLLOW_CHANCE:
			entity1_pending_room = room_name
			entity1_pending_spawn_right = spawn_on_right
		else:
			entity1_pending_room = ""
	current_room = room_name
	emit_signal("room_changed", room_name)
	get_tree().change_scene_to_file(scene_path)

func _run_breach_audio() -> void:
	alarm_active = true
	get_tree().call_group("hud", "set_alarm_tint", true)

	var voice := AudioStreamPlayer.new()
	voice.stream = BUTTON_VOICE
	get_tree().root.add_child(voice)
	await get_tree().process_frame
	voice.play()
	await voice.finished
	voice.queue_free()

	while alarm_active and not entity1_dead:
		var alarm := AudioStreamPlayer.new()
		alarm.stream = ALARM_SOUND
		get_tree().root.add_child(alarm)
		await get_tree().process_frame
		alarm.play()
		get_tree().call_group("hud", "flash_alarm_lights")
		await alarm.finished
		alarm.queue_free()
		if alarm_active and not entity1_dead:
			await get_tree().create_timer(ALARM_GAP).timeout

	get_tree().call_group("hud", "set_alarm_tint", false)
