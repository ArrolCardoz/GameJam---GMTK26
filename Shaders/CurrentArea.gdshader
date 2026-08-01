shader_type canvas_item;

const float MAX_SPEED = 3.0;
const float MAX_THICKNESS = 20.0;

uniform float _speed : hint_range(0, 1) = 0.5;
uniform float _thickness : hint_range(0, 1) = 0.5;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float stripe_count = MAX_THICKNESS * _thickness;
	float speed_val = MAX_SPEED * _speed;
	//always add time to create offset and do not multiply
	float wave = sin((UV.y * stripe_count + fract(TIME * speed_val)) * TAU); // TAU for a clean full cycle

	// Normalize from [-1, 1] to [0, 1]
	float normalized_curve = 0.5 * (1.0 + wave);

	COLOR = vec4(tex.rgb, tex.a * normalized_curve);
}