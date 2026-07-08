extends Node2D

func _draw() -> void:
	# === BACK WALL ===
	draw_rect(Rect2(0, 0, 1280, 720), Color(0.09, 0.08, 0.09))

	# Wall tile grid (vertical lines only — no horizontal cut)
	for x in range(0, 1280, 160):
		draw_line(Vector2(x, 60), Vector2(x, 685), Color(0.12, 0.11, 0.12), 1)

	# Subtle horizontal trim at top and bottom of wall only
	draw_rect(Rect2(0, 56, 1280, 6), Color(0.16, 0.15, 0.16))
	draw_rect(Rect2(0, 676, 1280, 6), Color(0.16, 0.15, 0.16))

	# === CEILING ===
	draw_rect(Rect2(0, 0, 1280, 58), Color(0.06, 0.06, 0.07))

	# Ceiling light fixtures
	for lx in [250, 600, 950]:
		draw_rect(Rect2(lx - 45, 54, 90, 12), Color(0.65, 0.62, 0.55))
		draw_rect(Rect2(lx - 45, 54, 90, 12), Color(0.4, 0.38, 0.32), false, 1)
		# Light cone (very faint yellow)
		draw_colored_polygon(PackedVector2Array([
			Vector2(lx - 38, 66),
			Vector2(lx + 38, 66),
			Vector2(lx + 100, 400),
			Vector2(lx - 100, 400)
		]), Color(0.85, 0.8, 0.5, 0.05))

	# === FLOOR ===
	draw_rect(Rect2(0, 682, 1280, 38), Color(0.11, 0.10, 0.10))
	for x in range(0, 1280, 80):
		draw_line(Vector2(x, 682), Vector2(x, 720), Color(0.08, 0.07, 0.06), 1)

	# Green slime stains on floor
	draw_rect(Rect2(530, 692, 70, 10), Color(0.08, 0.5, 0.04, 0.65))
	draw_rect(Rect2(810, 696, 45, 7), Color(0.08, 0.5, 0.04, 0.45))

	# === RECEPTION DESK ===
	# Desk body
	draw_rect(Rect2(180, 640, 230, 44), Color(0.22, 0.16, 0.10))
	draw_rect(Rect2(180, 640, 230, 44), Color(0.32, 0.24, 0.16), false, 2)
	# Desk front panel detail
	draw_rect(Rect2(190, 648, 210, 28), Color(0.18, 0.13, 0.08))
	# Desk top surface
	draw_rect(Rect2(178, 636, 234, 8), Color(0.28, 0.20, 0.12))

	# === BLACKSTONE SIGN (on wall above desk) ===
	draw_rect(Rect2(185, 200, 220, 50), Color(0.06, 0.06, 0.08))
	draw_rect(Rect2(185, 200, 220, 50), Color(0.35, 0.3, 0.2), false, 2)
	# Glowing red text placeholder bars
	draw_rect(Rect2(198, 212, 192, 6), Color(0.7, 0.1, 0.1, 0.9))
	draw_rect(Rect2(210, 224, 168, 5), Color(0.5, 0.08, 0.08, 0.7))
	draw_rect(Rect2(222, 236, 144, 4), Color(0.35, 0.06, 0.06, 0.5))

	# === SUPPLY CLOSET ===
	draw_rect(Rect2(24, 500, 90, 184), Color(0.18, 0.14, 0.10))
	draw_rect(Rect2(24, 500, 90, 184), Color(0.28, 0.22, 0.16), false, 2)
	# Door handle
	draw_circle(Vector2(102, 592), 4, Color(0.45, 0.38, 0.2))
	# Closet label
	draw_rect(Rect2(30, 510, 78, 18), Color(0.1, 0.08, 0.06))

	# === DOORFRAME RIGHT ===
	draw_rect(Rect2(1148, 460, 14, 224), Color(0.22, 0.22, 0.28))
	draw_rect(Rect2(1242, 460, 14, 224), Color(0.22, 0.22, 0.28))
	draw_rect(Rect2(1148, 458, 108, 14), Color(0.22, 0.22, 0.28))
	# Door interior (dark)
	draw_rect(Rect2(1162, 472, 80, 212), Color(0.04, 0.04, 0.06))
	# LAB 01 sign above door
	draw_rect(Rect2(1152, 432, 100, 24), Color(0.06, 0.06, 0.08))
	draw_rect(Rect2(1152, 432, 100, 24), Color(0.3, 0.28, 0.22), false, 1)

	# === EMERGENCY LIGHT (top right, red, flickery) ===
	draw_circle(Vector2(1220, 38), 12, Color(0.6, 0.04, 0.04, 0.9))
	draw_circle(Vector2(1220, 38), 8, Color(0.9, 0.1, 0.1))

	# Biohazard sign on right wall
	draw_rect(Rect2(1090, 280, 44, 44), Color(0.12, 0.10, 0.06))
	draw_rect(Rect2(1090, 280, 44, 44), Color(0.5, 0.4, 0.05), false, 2)
