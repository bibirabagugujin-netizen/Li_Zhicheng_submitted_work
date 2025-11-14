shader_type spatial;
render_mode unshaded,vertex_lighting;

uniform sampler2D depth_texture : hint_depth_texture,filter_linear_mipmap;
uniform sampler2D normal_texture : hint_normal_roughness_texture,filter_linear_mipmap;
uniform sampler2D screen_texture: hint_screen_texture,filter_linear_mipmap;

group_uniforms edge;
uniform vec3 edge_color : source_color = vec3(0.0, 0.0, 0.0);
uniform float edge_threshold: hint_range(0.001, 1.0, 0.001) = 0.01;
uniform float depth_edge_strength :hint_range(0.0, 100.0, 0.01) = 2.0;
uniform float normal_edge_strength :hint_range(0.0, 100.0, 0.01) = 0.05;

group_uniforms hatch;
uniform float luminance_edge1: hint_range(0.001, 1.0, 0.001) = 0.75;
uniform float luminance_edge2:hint_range(0.001, 1.0, 0.001) = 0.5;
uniform float luminance_edge3:hint_range(0.001, 1.0, 0.001) = 0.25;
uniform sampler2D hatch_texture: filter_nearest,repeat_enable;
uniform float hatch_scale:hint_range(0.001, 100.0, 0.001) = 3.0;
uniform vec3 hatch_color: source_color = vec3(0.0);
uniform float hatch_distorted_factor: hint_range(0.0, 10.0, 0.001) = 0.1;


group_uniforms noise;
uniform sampler2D noise_texture: source_color;
uniform float noise_offset_intensity : hint_range(0.0, 0.2, 0.001) = 0.002;



float color_luminance(vec3 color) {
	return dot(color, vec3(0.299, 0.587, 0.114));
}

float sobel_edge(vec2 uv, vec2 delta) {
	mat3 Gx = mat3(
		vec3(-1, -2, -1),
		vec3( 0,  0,  0),
		vec3( 1,  2,  1)
	);

	mat3 Gy = mat3(
		vec3(-1, 0, 1),
		vec3(-2, 0, 2),
		vec3(-1, 0, 1)
	);

	float depth_x = 0.0;
	float depth_y = 0.0;

	float normal_x = 0.0;
	float normal_y = 0.0;

	for(int i = -1; i <= 1; i++) {
		for(int j = -1; j <= 1; j++) {
			vec2 offest_uv = uv + vec2(float(i) * delta.x, float(j) * delta.y);
			float depth = texture(depth_texture, offest_uv).r;
			float normal = color_luminance(texture(normal_texture, offest_uv).rgb);
			depth_x += Gx[i+1][j+1] * depth;
			depth_y += Gy[i+1][j+1] * depth;

			normal_x += Gx[i+1][j+1] * normal;
			normal_y += Gy[i+1][j+1] * normal;
		}
	}

	float depth = length(vec2(depth_x, depth_y)) * depth_edge_strength;
	float normal = length(vec2(normal_x, normal_y)) * normal_edge_strength ;

	return 1.0 - step(length(vec2(depth , normal)), edge_threshold);
}

void vertex(){
	POSITION = vec4(VERTEX.xy,1.0,1.0);
}

void fragment() {
	vec2 screen_uv = SCREEN_UV;

    // 使用噪声值偏移uv
	vec2 uv = screen_uv + texture(noise_texture, screen_uv).xy * noise_offset_intensity;  // 0.02是偏移强度，可以根据需要调整

	// 描边
	float edge = sobel_edge(uv, 1.0 / VIEWPORT_SIZE);

	// 用颜色计算亮度
	float luminance = color_luminance(texture(screen_texture, uv).rgb);

	// 使用法向扭曲手绘线
	vec3 normal_sample = normalize(texture(normal_texture, uv).rgb * 2.0 - 1.0);
	vec2 distorted_uv = uv + normal_sample.xy * hatch_distorted_factor;


	if(texture(depth_texture, screen_uv).r < 0.001
		&& texture(depth_texture, screen_uv).r < 0.001
		&& edge <= 0.00001){
		// 根据深度剔除对背景（天空）的处理
		//discard ;
	}

	vec4 hatch_strength = texture(hatch_texture, distorted_uv * hatch_scale);
	float hatch = (1.0 - step(luminance_edge1, luminance)) * hatch_strength.r // 较浅阴影
				+ (1.0 - step(luminance_edge2, luminance)) * hatch_strength.g // 中等深度
				+ (1.0 - step(luminance_edge3, luminance)) * hatch_strength.b; // 最深
	hatch = clamp(hatch, 0.0, 1.0);

	vec3 color = mix(texture(screen_texture,uv).rgb, edge_color, edge);
	// 混入手绘线
	color = mix(color, hatch_color, hatch);
   
	ALBEDO = color;
	
	//ALBEDO = vec3(texture(depth_texture, screen_uv).r);
	//ALBEDO = texture(normal_texture, screen_uv).rgb;
	//ALBEDO = vec3(edge);
}