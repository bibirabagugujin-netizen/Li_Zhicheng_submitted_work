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

uniform float edge_merge_threshold : hint_range(0.001, 1.0, 0.001) = 0.02; // 用于合并边缘的阈值
uniform float edge_distance_threshold : hint_range(0.001, 1.0, 0.001) = 0.02; // 两条边缘线之间的最大距离

// 计算两点间的距离
float _distance(vec2 p1, vec2 p2) {
    return length(p1 - p2);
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

    // 计算Sobel算子卷积
    for(int i = -1; i <= 1; i++) {
        for(int j = -1; j <= 1; j++) {
            vec2 offset_uv = uv + vec2(float(i) * delta.x, float(j) * delta.y);
            float depth = texture(depth_texture, offset_uv).r;
            float normal = color_luminance(texture(normal_texture, offset_uv).rgb);
            depth_x += Gx[i+1][j+1] * depth;
            depth_y += Gy[i+1][j+1] * depth;

            normal_x += Gx[i+1][j+1] * normal;
            normal_y += Gy[i+1][j+1] * normal;
        }
    }

    // 计算深度和法线的边缘强度
    float depth = length(vec2(depth_x, depth_y)) * depth_edge_strength;
    float normal = length(vec2(normal_x, normal_y)) * normal_edge_strength;

    // 计算边缘强度
    float edge_strength = length(vec2(depth, normal));

    // 判断是否需要合并相近的边缘
    if (edge_strength < edge_merge_threshold) {
        return 0.0; // 合并：如果边缘强度小于阈值，则不绘制该边缘
    }

    return edge_strength;
}

void fragment() {
    vec2 screen_uv = SCREEN_UV;

    // 使用噪声值偏移uv
    vec2 uv = screen_uv + texture(noise_texture, screen_uv).xy * noise_offset_intensity;

    // 边缘检测
    float edge = sobel_edge(uv, 1.0 / VIEWPORT_SIZE);

    // 检查相邻像素的边缘线是否过近，如果是，则合并它们
    if (edge > edge_merge_threshold) {
        vec2 left_uv = uv + vec2(-1.0 / VIEWPORT_SIZE.x, 0.0);
        vec2 right_uv = uv + vec2(1.0 / VIEWPORT_SIZE.x, 0.0);

        float left_edge = sobel_edge(left_uv, 1.0 / VIEWPORT_SIZE);
        float right_edge = sobel_edge(right_uv, 1.0 / VIEWPORT_SIZE);

        // 如果相邻像素的边缘线非常接近，则在它们之间填充黑色
        if (left_edge > edge_merge_threshold && right_edge > edge_merge_threshold) {
            if (distance(uv, left_uv) < edge_distance_threshold || distance(uv, right_uv) < edge_distance_threshold) {
                edge = 1.0;  // 强制绘制黑色
            }
        }
    }

    // 使用边缘值涂黑
    vec3 color = mix(texture(screen_texture, uv).rgb, edge_color, edge);

    // 最终颜色输出
    ALBEDO = color;
}