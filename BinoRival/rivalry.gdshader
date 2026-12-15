shader_type spatial;

uniform vec4 left_color : source_color;
uniform vec4 right_color : source_color;

uniform float glow_intensity = 1.5;

void vertex() {

}


void fragment() {

    if (VIEW_INDEX == VIEW_MONO_LEFT) {
        ALBEDO = left_color.rgb;
		EMISSION = left_color.rgb * glow_intensity;
    } else {
        ALBEDO = right_color.rgb;
		EMISSION = right_color.rgb * glow_intensity;
    }
	 
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
