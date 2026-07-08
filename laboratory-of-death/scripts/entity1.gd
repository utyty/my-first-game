extends CharacterBody2D

const SPEED = 38.0
const PATROL_SPEED = 20.0
const GRAVITY = 900.0
const DETECT_RADIUS = 320.0
const HIT_RADIUS = 40.0
const STUN_TIME = 5.0
const HIT_COOLDOWN = 1.0

const KEYCARD_SCENE := preload("res://scenes/keycard_pickup.tscn")

const WALK_TEXTURES := [
	preload("res://assets/sprites/entity1_walk1.png"),
	preload("res://assets/sprites/entity1_walk2.png"),
	preload("res://assets/sprites/entity1_walk3.png"),
]

@export var patrol_left_x: float = 500.0
@export var patrol_right_x: float = 1100.0
@export var sanity_drain_radius: float = 260.0
@export var sanity_drain_per_sec: float = 8.0

@onready var sprite: AnimatedSprite2D = $Sprite2D
@onready var body_shape: CollisionShape2D = $CollisionShape2D
@onready var slow_aura: Area2D = $SlowAura
@onready var gm = get_node("/root/GameManager")

var active: bool = false
var stunned: bool = false
var dead: bool = false
var stun_timer: float = 0.0
var patrol_dir: int = 1
var dropped_card: bool = false
var hit_cooldown: float = 0.0

func _ready() -> void:
	add_to_group("entity1")
	visible = false
	set_physics_process(false)
	body_shape.disabled = true
	slow_aura.monitoring = false
	_build_sprite_frames()
	slow_aura.body_entered.connect(_on_slow_aura_entered)
	slow_aura.body_exited.connect(_on_slow_aura_exited)

	if gm.entity1_active and not gm.entity1_dead and gm.entity1_pending_room == gm.current_room:
		gm.entity1_pending_room = ""
		_arrive_after_delay(gm.entity1_pending_spawn_right)

func _build_sprite_frames() -> void:
	var frames := SpriteFrames.new()

	frames.add_animation("walk")
	frames.set_animation_loop("walk", true)
	frames.set_animation_speed("walk", 6.0)
	for tex in WALK_TEXTURES:
		frames.add_frame("walk", SpriteUtils.strip_white_background(tex))

	frames.add_animation("idle")
	frames.set_animation_loop("idle", true)
	frames.set_animation_speed("idle", 1.0)
	frames.add_frame("idle", SpriteUtils.strip_white_background(WALK_TEXTURES[0]))

	sprite.sprite_frames = frames
	sprite.play("idle")

func activate() -> void:
	if active or gm.entity1_dead:
		return
	active = true
	gm.entity1_active = true
	gm.entity1_health = gm.ENTITY1_MAX_HEALTH
	visible = true
	body_shape.disabled = false
	slow_aura.monitoring = true
	set_physics_process(true)
	get_tree().call_group("hud", "show_entity_health", gm.entity1_health, gm.ENTITY1_MAX_HEALTH)

func _arrive_after_delay(spawn_right: bool) -> void:
	await get_tree().create_timer(gm.ENTITY1_ARRIVAL_DELAY).timeout
	if gm.entity1_dead or dead:
		return
	global_position.x = 1150.0 if spawn_right else 130.0
	active = true
	visible = true
	body_shape.disabled = false
	slow_aura.monitoring = true
	set_physics_process(true)
	get_tree().call_group("hud", "show_entity_health", gm.entity1_health, gm.ENTITY1_MAX_HEALTH)

func stun() -> void:
	if not active or stunned or dead:
		return
	gm.entity1_health -= 1
	get_tree().call_group("hud", "update_entity_health", gm.entity1_health, gm.ENTITY1_MAX_HEALTH)
	if gm.entity1_health <= 0:
		_die()
		return
	stunned = true
	stun_timer = STUN_TIME
	velocity.x = 0
	sprite.modulate = Color(0.5, 0.5, 0.5)

func _die() -> void:
	dead = true
	stunned = false
	active = false
	set_physics_process(false)
	body_shape.disabled = true
	slow_aura.monitoring = false
	sprite.modulate = Color(0.2, 0.2, 0.2)
	gm.kill_entity1()
	if not dropped_card and not gm.has_keycard("red"):
		dropped_card = true
		_drop_keycard()

func _drop_keycard() -> void:
	var card = KEYCARD_SCENE.instantiate()
	card.global_position = global_position + Vector2(0, -10)
	get_parent().add_child(card)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if hit_cooldown > 0.0:
		hit_cooldown -= delta

	if stunned:
		stun_timer -= delta
		if stun_timer <= 0.0:
			stunned = false
			sprite.modulate = Color(1, 1, 1)
		velocity.x = 0
		sprite.play("idle")
		move_and_slide()
		return

	var player = get_tree().get_first_node_in_group("player")
	var can_see_player: bool = player != null and not player.is_hidden
	var dist: float = global_position.distance_to(player.global_position) if player else INF

	if can_see_player and dist < DETECT_RADIUS:
		var dir = sign(player.global_position.x - global_position.x)
		velocity.x = dir * SPEED
		sprite.flip_h = dir < 0
	else:
		velocity.x = patrol_dir * PATROL_SPEED
		if global_position.x < patrol_left_x:
			patrol_dir = 1
		elif global_position.x > patrol_right_x:
			patrol_dir = -1
		sprite.flip_h = patrol_dir < 0

	sprite.play("walk" if velocity.x != 0 else "idle")
	move_and_slide()

	if can_see_player:
		if dist < sanity_drain_radius:
			player.reduce_sanity(sanity_drain_per_sec * delta)
		if dist < HIT_RADIUS and hit_cooldown <= 0.0:
			player.take_damage()
			hit_cooldown = HIT_COOLDOWN

func _on_slow_aura_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.speed_multiplier = 0.5

func _on_slow_aura_exited(body: Node) -> void:
	if body.is_in_group("player"):
		body.speed_multiplier = 1.0
