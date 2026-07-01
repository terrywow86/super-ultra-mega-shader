#version 150

varying vec2 vTexCoord;

uniform sampler2D colortex0;
uniform sampler2D depthtex0;

uniform bool AMBIENT_OCCLUSION;
uniform float AO_STRENGTH;
uniform bool INDIRECT_LIGHTING;
uniform float INDIRECT_STRENGTH;

// Screen-space ambient occlusion
float calculateSSAO(sampler2D depthTex, vec2 uv) {
    float ao = 0.0;
    float depth = texture2D(depthTex, uv).r;
    
    // Sample around the pixel
    float samples = 8.0;
    for (float i = 0.0; i < samples; i++) {
        float angle = (i / samples) * 6.28318;
        vec2 offset = vec2(cos(angle), sin(angle)) * 0.01;
        
        float sampleDepth = texture2D(depthTex, uv + offset).r;
        float diff = depth - sampleDepth;
        
        if (diff > 0.0 && diff < 0.1) {
            ao += 1.0 - (diff / 0.1);
        }
    }
    
    return 1.0 - (ao / samples) * AO_STRENGTH;
}

// Indirect lighting approximation
vec3 calculateIndirectLight(vec3 color, vec2 uv) {
    // Sample surrounding pixels for indirect light
    vec3 indirect = vec3(0.0);
    
    int radius = 3;
    for (int x = -radius; x <= radius; x++) {
        for (int y = -radius; y <= radius; y++) {
            vec2 offset = vec2(float(x), float(y)) / 256.0;
            indirect += texture2D(colortex0, uv + offset).rgb;
        }
    }
    
    indirect /= float((radius * 2 + 1) * (radius * 2 + 1));
    return mix(color, indirect, INDIRECT_STRENGTH);
}

void main() {
    vec3 color = texture2D(colortex0, vTexCoord).rgb;
    
    // Apply ambient occlusion
    if (AMBIENT_OCCLUSION) {
        float ao = calculateSSAO(depthtex0, vTexCoord);
        color *= ao;
    }
    
    // Apply indirect lighting
    if (INDIRECT_LIGHTING) {
        color = calculateIndirectLight(color, vTexCoord);
    }
    
    gl_FragColor = vec4(color, 1.0);
}
