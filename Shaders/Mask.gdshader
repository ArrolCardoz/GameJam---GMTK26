shader_type canvas_item;
uniform float _mask:hint_range(0.0, 1.0)=1.;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float mask=1.-step(distance(vec2(0.5),UV),_mask);
	float final_alpha=mix(tex.a,0.,mask);
	COLOR = vec4(tex.rgb, final_alpha);
}
