shader_type canvas_item;
const float radius = 0.5;
const vec2 center = vec2(0.5,0.5);
uniform float width:hint_range(0.0, 0.5, 0.001) = 0.01;
uniform vec4 circle_color :source_color = vec4(0.0,0.8,0.0,1.0);


void fragment() {
	float distance_to_center = length(UV - center);
	if(distance_to_center < radius&&distance_to_center > radius - width){
		COLOR = circle_color;
	}else{
		COLOR = vec4(0.0,0.0,0.0,0.0);
	}
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
