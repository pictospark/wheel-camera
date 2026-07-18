shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE: hint_screen_texture;
uniform float contrast: hint_range(1.0,4);
uniform float brightness: hint_range(1.0,4);
uniform float saturation: hint_range(1.0,4);

void fragment() {
	vec3 c = textureLod(SCREEN_TEXTURE, SCREEN_UV, 0.0).rgb;
	c.rgb = mix(vec3(0.0), c.rgb, brightness);
	c.rgb = mix(vec3(0.5), c.rgb, contrast);
	c.rgb = mix(vec3(dot(vec3(1.0), c.rgb) * 0.333), c.rgb, saturation);
	
	//COLOR = (vec4(c.r,c.g,c.b,1.0)+ vec4(255,255,255,q))/4.0;
	COLOR.rgb = c;
}
