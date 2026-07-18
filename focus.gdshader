//i cant figure out how to incorpotate this into the main filters oops
shader_type canvas_item;
uniform float focus: hint_range(1.0,4);
void fragment() {
		float x = abs(UV.r-.5)*2.0;
	float y = abs(UV.g-.5)*2.0;
	float q = 1.0-(1.0-sqrt(x*x+y*y)/1.1)/(0.1*focus);
	COLOR = vec4(0, 0, 0, q)*2.0;
}
