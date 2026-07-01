#version 150

varying vec2 vTexCoord;

uniform sampler2D colortex0;

uniform float EXPOSURE;
uniform float SATURATION;
uniform bool COLOR_GRADING;
uniform float WARMTH;

void main() {
    vec3 color = texture2D(colortex0, vTexCoord).rgb;
    
    // Exposure adjustment
    color *= EXPOSURE;
    
    // Color grading and saturation
    if (COLOR_GRADING) {
        // Adjust saturation
        float lum = dot(color, vec3(0.2126, 0.7152, 0.0722));
        color = mix(vec3(lum), color, SATURATION);
        
        // Apply warmth
        if (WARMTH > 0.0) {
            color.r += WARMTH * 0.1;
            color.b -= WARMTH * 0.05;
        } else if (WARMTH < 0.0) {
            color.r += WARMTH * 0.05;
            color.b -= WARMTH * 0.1;
        }
    }
    
    // Final color output
    gl_FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
