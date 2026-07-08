extends Node2D

@export var rotation_deg: float = -4.0

func _ready() -> void:
	rotation = deg_to_rad(rotation_deg)

func _draw() -> void:
	var w = 36.0
	var h = 38.0
	var fold = 8.0

	# Paper body
	draw_colored_polygon(PackedVector2Array([
		Vector2(-w/2, -h/2),
		Vector2(w/2 - fold, -h/2),
		Vector2(w/2, -h/2 + fold),
		Vector2(w/2, h/2),
		Vector2(-w/2, h/2)
	]), Color(0.96, 0.91, 0.45))

	# Folded corner triangle (darker)
	draw_colored_polygon(PackedVector2Array([
		Vector2(w/2 - fold, -h/2),
		Vector2(w/2, -h/2 + fold),
		Vector2(w/2 - fold, -h/2 + fold)
	]), Color(0.72, 0.65, 0.22))

	# Horizontal lines (like ruled paper)
	for i in range(3):
		var y = -h/2 + 12 + i * 8
		draw_line(Vector2(-w/2 + 4, y), Vector2(w/2 - 6, y), Color(0.6, 0.55, 0.2, 0.5), 1)

	# Small pencil icon at bottom right
	draw_rect(Rect2(w/2 - 12, h/2 - 10, 8, 3), Color(0.4, 0.3, 0.1, 0.6))
