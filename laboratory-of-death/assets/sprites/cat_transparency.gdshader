shader_type canvas_item;

void fragment() {
	vec4 col = texture(TEXTURE, UV);
	// Drop pixels that are very light (leftover white background)
	if (col.r > 0.92 && col.g > 0.92 && col.b > 0.92) {
		col.a = 0.0;
	}
	COLOR = col;
}
