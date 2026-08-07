shader_type canvas_item;

const float MAX_PIXELATED_UV=16.;

group_uniforms Radius;
uniform float _radius_outer:hint_range(0.0, 1.0)=0.5;
uniform float _radius_inner:hint_range(0.0, 1.0)=0.5;
uniform float _pixel_size:hint_range(0.0, 1.0,0.1);
uniform vec4 _ring_color:source_color=vec4(1.);


group_uniforms Arrow;
uniform vec3 _arrow_color : source_color = vec3(1.0, 0.8, 0.0);
uniform float pulse_speed : hint_range(0.0, 20.0) = 5.0;
uniform float _arrow_base: hint_range(-1.0, 1.0) = -0.5;
uniform float _arrow_head: hint_range(-1.0, 1.0) = 0.5;
uniform float _arrow_width: hint_range(-1.0, 1.0) = 0.8;
uniform float _rotation_degrees: hint_range(0.0, 1.0) = 0.0;

void fragment() {
	//circle
	vec2 texture_size_px= 1.0 / TEXTURE_PIXEL_SIZE;
	float size=10.*_pixel_size;
	size=pow(2,size);
	vec2 grid = vec2(size,size);
	vec2 pixel_uv= floor((UV*grid)+0.5)/grid;
	float dist=distance(vec2(0.5),pixel_uv);
	float outer_circle_mask=step(dist,_radius_outer);
	float inner_circle_mask=step(dist,_radius_inner);
	float final_circle=outer_circle_mask-inner_circle_mask;
	vec4 final_radius=vec4(_ring_color.rgb,final_circle*_ring_color.a);

	//Arrow
		vec2 uv = UV * 2.0 - 1.0;

	//ROTATION LOGIC
	float rads = _rotation_degrees*TAU;
	float cos_angle = cos(rads);
	float sin_angle = sin(rads);

	// Apply 2D rotation matrix around the center (0,0)
	mat2 rotation_matrix = mat2(
		vec2(cos_angle, -sin_angle),
		vec2(sin_angle, cos_angle)
	);
	uv = rotation_matrix * uv;

	// pulsing effect
	float pulse = sin(TIME * pulse_speed) * 0.1 + 0.9;
	bool is_arrow = (uv.x > _arrow_base && uv.x < _arrow_head)
	 		&& (abs(uv.y) < (_arrow_head - uv.x) * _arrow_width);
	vec3 final_arrow_color=min(vec3(_arrow_color * pulse),vec3(1.));
	vec4 final_arrow = vec4(final_arrow_color,float(is_arrow));
	COLOR=mix(final_radius,final_arrow,final_arrow.a);

}
