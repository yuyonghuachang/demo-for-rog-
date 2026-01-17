shader_type canvas_item;
uniform vec4 shad_color : source_color = vec4(0,0,0,1);
uniform float width = -50;
uniform float rotation;

//void vertex() {

	// Called for every vertex the material is visible on.
//}

void fragment() {
	mat2 rot_mat = mat2(
         vec2( cos(rotation), -sin(rotation)),
         vec2(sin(rotation), cos(rotation))
     );
     // 计算旋转后的偏移向量
     vec2 rotated_offset = rot_mat * TEXTURE_PIXEL_SIZE*width;
	
	vec2 uv = UV;
	vec2 uv_s = uv + rotated_offset;
	vec4 color_original = texture(TEXTURE,UV);
	vec4 color_s = texture(TEXTURE,uv_s);
	 color_s.rgb = shad_color.rgb;
	vec4 color_end = mix(color_s,color_original,color_original.a);
	COLOR = color_end;

}