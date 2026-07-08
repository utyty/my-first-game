class_name SpriteUtils
extends RefCounted

static func remove_white_background(sprite: Sprite2D, threshold: float = 0.80) -> void:
	sprite.texture = strip_white_background(sprite.texture, threshold)

static func strip_white_background(texture: Texture2D, threshold: float = 0.80) -> ImageTexture:
	var img: Image = texture.get_image()
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width()
	var h := img.get_height()
	var visited := {}
	var queue: Array = []

	for x in range(w):
		queue.append(Vector2i(x, 0))
		queue.append(Vector2i(x, h - 1))
	for y in range(h):
		queue.append(Vector2i(0, y))
		queue.append(Vector2i(w - 1, y))

	while queue.size() > 0:
		var pos: Vector2i = queue.pop_back()
		if visited.has(pos):
			continue
		if pos.x < 0 or pos.x >= w or pos.y < 0 or pos.y >= h:
			continue
		var c: Color = img.get_pixel(pos.x, pos.y)
		if c.r > threshold and c.g > threshold and c.b > threshold and c.a > 0.1:
			visited[pos] = true
			img.set_pixel(pos.x, pos.y, Color(0, 0, 0, 0))
			queue.append(Vector2i(pos.x + 1, pos.y))
			queue.append(Vector2i(pos.x - 1, pos.y))
			queue.append(Vector2i(pos.x, pos.y + 1))
			queue.append(Vector2i(pos.x, pos.y - 1))
		else:
			visited[pos] = true

	return ImageTexture.create_from_image(img)
