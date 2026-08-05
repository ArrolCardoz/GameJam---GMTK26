shader_type canvas_item;

const float MAX_SPEED = 3.0;
const float MAX_LINES = 25.0;

uniform float _speed : hint_range(0, 1) = 0.5;
uniform float _num_of_lines : hint_range(0, 1) = 0.5;
uniform float _invis_line_thickness : hint_range(0.0, 1.0) = 0.5;
//uniform float _mask:hint_range(0.0, 1.0)=0.;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float stripe_count = round(MAX_LINES * _num_of_lines);
	float speed_val = MAX_SPEED * _speed;
	//always add time to create offset and do not multiply
	float wave = sin((SCREEN_UV.y * stripe_count + fract(TIME * speed_val)) * TAU); // TAU for a clean full cycle

	// Normalize from [-1, 1] to [0, 1]
	float normalized_curve = 0.5 * (1.0 + wave);
	normalized_curve=1.-normalized_curve;
	float line = step(normalized_curve,_invis_line_thickness);
	//float mask=1.-step(distance(vec2(0.5),UV),_mask);
	//float final_alpha=mix(tex.a *1.-line,0.,mask);
	float final_alpha=tex.a *1.-line;
	COLOR = vec4(tex.rgb, final_alpha);

}