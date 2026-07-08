extends CanvasLayer

@onready var sanity_bar = $SanityPanel/SanityBar
@onready var sanity_label = $SanityPanel/SanityLabel
@onready var message_label = $MessageLabel
@onready var note_panel = $NotePanel
@onready var note_text = $NotePanel/NoteText
@onready var vignette = $Vignette
@onready var message_timer = $MessageTimer
@onready var interact_hint = $InteractHint
@onready var alarm_tint = $AlarmTint
@onready var entity_health_panel = $EntityHealthPanel
@onready var entity_health_bar = $EntityHealthPanel/EntityHealthBar
@onready var hearts = [$HeartIcons/Heart1, $HeartIcons/Heart2, $HeartIcons/Heart3]

func _ready() -> void:
	add_to_group("hud")
	note_panel.visible = false
	message_label.visible = false
	interact_hint.visible = false
	alarm_tint.visible = false
	entity_health_panel.visible = false
	for heart in hearts:
		heart.add_theme_font_size_override("font_size", 40)
		heart.add_theme_color_override("font_color", Color(0.85, 0.05, 0.05))
	if get_node("/root/GameManager").alarm_active:
		set_alarm_tint(true)

func update_sanity(value: float) -> void:
	sanity_bar.value = value
	sanity_label.text = "SANITY %d%%" % int(value)
	vignette.modulate.a = (100.0 - value) / 100.0 * 0.75
	if value < 30:
		sanity_bar.modulate = Color(0.9, 0.1, 0.1)
	elif value < 60:
		sanity_bar.modulate = Color(0.9, 0.6, 0.1)
	else:
		sanity_bar.modulate = Color(0.2, 0.8, 0.3)

func update_keycards(_cards: Array) -> void:
	pass

func update_health(value: int) -> void:
	for i in range(hearts.size()):
		hearts[i].text = "♥" if i < value else "♡"

func show_game_over() -> void:
	var overlay := ColorRect.new()
	overlay.color = Color(0, 0, 0, 0)
	overlay.anchors_preset = 15
	overlay.anchor_right = 1.0
	overlay.anchor_bottom = 1.0
	overlay.z_index = 200
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(overlay)

	var label := Label.new()
	label.text = "GAME OVER"
	label.add_theme_font_size_override("font_size", 64)
	label.add_theme_color_override("font_color", Color(0.8, 0.05, 0.05))
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.anchors_preset = 15
	label.anchor_right = 1.0
	label.anchor_bottom = 1.0
	label.modulate.a = 0.0
	overlay.add_child(label)

	var tween := create_tween()
	tween.tween_property(overlay, "color:a", 1.0, 1.0)
	tween.parallel().tween_property(label, "modulate:a", 1.0, 1.0).set_delay(0.6)
	tween.tween_interval(1.5)
	tween.tween_callback(func(): get_node("/root/GameManager").reset_game())

func update_ingredients(collected: Array) -> void:
	var emojis = {"Edible Plushy": "🧸", "Hamburger": "🍔", "Growth Potion": "🧪", "Good Potion": "💚", "Fighting Potion": "⚗️"}
	var text = "Ingredients: "
	for name in ["Edible Plushy", "Hamburger", "Growth Potion", "Good Potion", "Fighting Potion"]:
		if name in collected:
			text += emojis[name]
		else:
			text += "▢"
	show_message(text)

func set_alarm_tint(active: bool) -> void:
	alarm_tint.visible = active
	if active:
		alarm_tint.color = Color(0.6, 0.0, 0.0, 0.18)

func flash_alarm_lights() -> void:
	var flash_tween := create_tween()
	for i in range(3):
		flash_tween.tween_property(alarm_tint, "color:a", 0.55, 0.08)
		flash_tween.tween_property(alarm_tint, "color:a", 0.18, 0.18)

func show_entity_health(current: int, max_value: int) -> void:
	entity_health_panel.visible = true
	entity_health_bar.max_value = max_value
	entity_health_bar.value = current

func update_entity_health(current: int, max_value: int) -> void:
	entity_health_bar.max_value = max_value
	entity_health_bar.value = current
	if current <= 0:
		hide_entity_health()

func hide_entity_health() -> void:
	entity_health_panel.visible = false

func show_interact_hint(text: String) -> void:
	interact_hint.text = text
	interact_hint.visible = true

func hide_interact_hint() -> void:
	interact_hint.visible = false

func show_message(text: String) -> void:
	message_label.text = text
	message_label.visible = true
	message_timer.start()

func show_note(text: String) -> void:
	note_text.text = text
	var font = load("res://assets/fonts/Courier.ttf")
	note_text.add_theme_font_override("font", font)
	note_text.add_theme_color_override("font_color", Color(0.78, 0.88, 0.5))
	note_text.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 1))
	note_text.add_theme_constant_override("shadow_offset_x", 2)
	note_text.add_theme_constant_override("shadow_offset_y", 2)
	note_text.add_theme_font_size_override("font_size", 18)
	note_panel.visible = true

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_action_pressed("ui_cancel") and note_panel.visible:
		note_panel.visible = false

func _on_message_timer_timeout() -> void:
	message_label.visible = false
