extends CharacterBody2D

signal sanity_changed(new_value: float)

const SPEED = 180.0
const JUMP_VELOCITY = -420.0
const GRAVITY = 900.0

var sanity: float = 100.0
var health: int = 3
var is_hidden: bool = false
var shatter_uses: int = 0
var speed_multiplier: float = 1.0
var near_interactable: Node = null

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	SpriteUtils.remove_white_background(sprite)


func _physics_process(delta: float) -> void:
	if not is_hidden:
		if not is_on_floor():
			velocity.y += GRAVITY * delta

		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		var direction = Input.get_axis("move_left", "move_right")
		if direction != 0:
			velocity.x = direction * SPEED * speed_multiplier
			sprite.flip_h = direction < 0
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()

	if Input.is_action_just_pressed("interact"):
		if near_interactable != null and near_interactable.has_method("interact"):
			near_interactable.interact(self)

	if Input.is_action_just_pressed("swing") and shatter_uses > 0 and not is_hidden:
		_swing_shatter()


func _swing_shatter() -> void:
	shatter_uses -= 1
	# Tell nearby entity 1 to get stunned
	var area = $SwingArea
	for body in area.get_overlapping_bodies():
		if body.is_in_group("entity1"):
			body.stun()
	if shatter_uses <= 0:
		# Weapon breaks
		get_tree().call_group("hud", "show_message", "Monster Shatter broke!")

func set_near_interactable(node: Node) -> void:
	near_interactable = node

func clear_near_interactable(node: Node) -> void:
	if near_interactable == node:
		near_interactable = null

func hide_in_spot() -> void:
	is_hidden = true
	sprite.modulate.a = 0.3
	velocity = Vector2.ZERO

func unhide() -> void:
	is_hidden = false
	sprite.modulate.a = 1.0

func reduce_sanity(amount: float) -> void:
	sanity = max(0.0, sanity - amount)
	emit_signal("sanity_changed", sanity)

func take_damage() -> void:
	if health <= 0:
		return
	health -= 1
	get_tree().call_group("hud", "update_health", health)
	if health <= 0:
		_die()

func _die() -> void:
	set_physics_process(false)
	get_tree().call_group("hud", "show_game_over")
