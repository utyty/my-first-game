extends Node2D

var facing_left: bool = false

func set_facing(left: bool) -> void:
	facing_left = left
	scale.x = -1 if left else 1

func _draw() -> void:
	# === BODY (scientist coat - white) ===
	draw_rect(Rect2(-12, -38, 24, 28), Color(0.95, 0.95, 0.95))
	# Coat lapels
	draw_rect(Rect2(-12, -38, 8, 12), Color(0.85, 0.85, 0.85))
	draw_rect(Rect2(4, -38, 8, 12), Color(0.85, 0.85, 0.85))
	# Orange shirt under coat
	draw_rect(Rect2(-5, -36, 10, 10), Color(0.95, 0.55, 0.1))

	# === LEGS ===
	draw_rect(Rect2(-10, -10, 8, 12), Color(0.2, 0.2, 0.35))
	draw_rect(Rect2(2, -10, 8, 12), Color(0.2, 0.2, 0.35))
	# Feet
	draw_rect(Rect2(-12, 0, 10, 6), Color(1.0, 0.7, 0.4))
	draw_rect(Rect2(2, 0, 10, 6), Color(1.0, 0.7, 0.4))

	# === HEAD (Scratch Cat orange) ===
	draw_rect(Rect2(-14, -60, 28, 24), Color(1.0, 0.6, 0.15))
	# Ears (pointed)
	var ear_color = Color(1.0, 0.6, 0.15)
	draw_colored_polygon(PackedVector2Array([
		Vector2(-14, -60), Vector2(-8, -60), Vector2(-14, -72)
	]), ear_color)
	draw_colored_polygon(PackedVector2Array([
		Vector2(8, -60), Vector2(14, -60), Vector2(14, -72)
	]), ear_color)
	# Inner ear pink
	draw_colored_polygon(PackedVector2Array([
		Vector2(-12, -62), Vector2(-9, -62), Vector2(-12, -69)
	]), Color(1.0, 0.75, 0.75))
	draw_colored_polygon(PackedVector2Array([
		Vector2(9, -62), Vector2(12, -62), Vector2(12, -69)
	]), Color(1.0, 0.75, 0.75))

	# === GOGGLES (scientist) ===
	# Goggle strap
	draw_rect(Rect2(-14, -55, 28, 5), Color(0.25, 0.2, 0.15))
	# Left lens
	draw_rect(Rect2(-13, -58, 10, 10), Color(0.15, 0.6, 0.85, 0.85))
	draw_rect(Rect2(-13, -58, 10, 10), Color(0.6, 0.5, 0.2), false, 2)
	# Right lens
	draw_rect(Rect2(3, -58, 10, 10), Color(0.15, 0.6, 0.85, 0.85))
	draw_rect(Rect2(3, -58, 10, 10), Color(0.6, 0.5, 0.2), false, 2)
	# Lens glint
	draw_rect(Rect2(-11, -56, 3, 3), Color(1, 1, 1, 0.6))
	draw_rect(Rect2(5, -56, 3, 3), Color(1, 1, 1, 0.6))

	# === NOSE & MOUTH ===
	draw_rect(Rect2(-2, -46, 4, 3), Color(0.9, 0.5, 0.5))
	# Whiskers
	draw_line(Vector2(-14, -44), Vector2(-4, -45), Color(0.3, 0.2, 0.1), 1)
	draw_line(Vector2(-14, -42), Vector2(-4, -43), Color(0.3, 0.2, 0.1), 1)
	draw_line(Vector2(4, -45), Vector2(14, -44), Color(0.3, 0.2, 0.1), 1)
	draw_line(Vector2(4, -43), Vector2(14, -42), Color(0.3, 0.2, 0.1), 1)

	# === TAIL ===
	draw_line(Vector2(12, -20), Vector2(22, -30), Color(1.0, 0.6, 0.15), 4)
	draw_line(Vector2(22, -30), Vector2(26, -20), Color(1.0, 0.6, 0.15), 4)

	# === ARMS ===
	draw_rect(Rect2(-20, -36, 8, 20), Color(0.95, 0.95, 0.95))
	draw_rect(Rect2(12, -36, 8, 20), Color(0.95, 0.95, 0.95))
	# Paws
	draw_rect(Rect2(-22, -18, 10, 8), Color(1.0, 0.7, 0.4))
	draw_rect(Rect2(12, -18, 10, 8), Color(1.0, 0.7, 0.4))
