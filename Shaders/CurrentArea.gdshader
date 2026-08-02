shader_type canvas_item;

const float MAX_SPEED = 3.0;
const float MAX_THICKNESS = 25.0;

uniform float _speed : hint_range(0, 1) = 0.5;
uniform float _thickness : hint_range(0, 1) = 0.5;
uniform float _line_thickness : hint_range(0.0, 1.0) = 0.5;
uniform float scale:hint_range(0.0, 2.0)=0.;

void vertex() {
	mat3 scale_matrix=mat3(vec3(scale,0,0),vec3(0,scale,0),vec3(0,0,scale));
	vec3 result_matrix=scale_matrix*vec3(VERTEX,1.);
	VERTEX=result_matrix.xy;
}

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float stripe_count = round(MAX_THICKNESS * _thickness);
	float speed_val = MAX_SPEED * _speed;
	//always add time to create offset and do not multiply
	float wave = sin((SCREEN_UV.y * stripe_count + fract(TIME * speed_val)) * TAU); // TAU for a clean full cycle

	// Normalize from [-1, 1] to [0, 1]
	float normalized_curve = 0.5 * (1.0 + wave);
	normalized_curve=1.-normalized_curve;
	float line = step(1.0 - _line_thickness, normalized_curve);
	COLOR = vec4(tex.rgb, (tex.a *1.-line));

}