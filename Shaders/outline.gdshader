shader_type canvas_item;
render_mode light_only ;

const float max_line_thickness = 2.0;

uniform vec4 line_color : source_color = vec4(1.0);
uniform float line_thickness : hint_range(0.0, 1.0, 0.25) = 0.25;

void fragment() {
	float dx[8] = {1.0, -1.0, 0.0, 0.0, 1.0, 1.0, -1.0, -1.0};
	float dy[8] = {0.0, 0.0, 1.0, -1.0, 1.0, -1.0, 1.0, -1.0};

	vec4 color = texture(TEXTURE, UV);
	vec2 pixel_size = TEXTURE_PIXEL_SIZE * line_thickness * max_line_thickness;

	float final_outline = 0.0;

	for (int i = 0; i < 8; i++) {
		vec2 offset = vec2(dx[i] * pixel_size.x, dy[i] * pixel_size.y);
		final_outline += texture(TEXTURE, UV + offset).a;
	}

	final_outline = min(final_outline, 1.0);

	COLOR = mix(color, line_color, final_outline - color.a);
}