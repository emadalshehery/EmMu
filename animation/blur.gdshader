shader_type canvas_item;

// Blurs whatever is drawn behind this node. Put it on a full-screen ColorRect.
uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform float blur = 6.0;                          // blur size in pixels
uniform float dim : hint_range(0.0, 1.0) = 0.35;   // how much to darken

void fragment() {
	vec2 px = SCREEN_PIXEL_SIZE * blur;
	vec3 sum = vec3(0.0);
	for (int x = -2; x <= 2; x++) {
		for (int y = -2; y <= 2; y++) {
			sum += textureLod(screen_tex, SCREEN_UV + vec2(float(x), float(y)) * px, 1.0).rgb;
		}
	}
	COLOR = vec4(sum / 25.0 * (1.0 - dim), 1.0);
}
