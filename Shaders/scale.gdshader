shader_type canvas_item;

uniform float scale:hint_range(0.0, 2.0)=0.;

void vertex() {
	mat3 scale_matrix=mat3(vec3(scale,0,0),vec3(0,scale,0),vec3(0,0,scale));
	vec3 result_matrix=scale_matrix*vec3(VERTEX,1.);
	VERTEX=result_matrix.xy;
}
