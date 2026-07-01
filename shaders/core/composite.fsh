#version 150

varying vec2 vTexCoord;

uniform sampler2D colortex0;  // Diffuse
uniform sampler2D colortex1;  // Normal
uniform sampler2D colortex2;  // Data
uniform sampler2D colortex3;  // Light
uniform sampler2D depthtex0;  // Depth
uniform sampler2D shadowtex0; // Shadow

uniform mat4 gbufferProjectionInverse;
uniform mat4 gbufferModelViewInverse;
uniform vec3 sunPosition;
uniform vec3 moonPosition;
uniform float worldTime;
uniform float rainStrength;

uniform bool VOLUMETRIC_FOG;
uniform float VOLUMETRIC_FOG_INTENSITY;
uniform bool BLOOM;
uniform float BLOOM_STRENGTH;
uniform bool TONE_MAPPING;
uniform float EXPOSURE;
uniform float SATURATION;

vec3 getSunColor(vec3 normal) {
    // Dynamic sun color based on time
    float time = mod(worldTime, 24000.0) / 24000.0;
    
    // Sunrise (0-0.25)
    if (time < 0.25) {
        float t = time / 0.25;
        return mix(vec3(0.1, 0.1, 0.3), vec3(1.0, 0.7, 0.3), t);
    }
    // Day (0.25-0.5)
    else if (time < 0.5) {
        return vec3(1.0, 1.0, 1.0);
    }
    // Sunset (0.5-0.75)
    else if (time < 0.75) {
        float t = (time - 0.5) / 0.25;
        return mix(vec3(1.0, 1.0, 1.0), vec3(1.0, 0.4, 0.1), t);
    }
    // Night (0.75-1.0)
    else {
        return vec3(0.1, 0.1, 0.2);
    }
}

vec3 getMoonColor() {
    // Moon is more blue-ish at night
    return vec3(0.8, 0.85, 1.0) * 0.6;
}

// Volumetric fog calculation
vec3 volumetricFog(vec3 color, vec3 position, float depth) {
    if (!VOLUMETRIC_FOG) return color;
    
    float fog = depth / 256.0;
    fog = clamp(fog, 0.0, 1.0);
    fog = fog * fog; // Smooth falloff
    
    // Sky color for fog
    vec3 skyColor = getSunColor(vec3(0.0, 1.0, 0.0));
    
    return mix(color, skyColor, fog * VOLUMETRIC_FOG_INTENSITY);
}

// Bloom effect
vec3 bloom(vec3 color) {
    if (!BLOOM) return color;
    
    // Bloom bright areas
    float brightness = dot(color, vec3(0.2126, 0.7152, 0.0722));
    return color + color * brightness * BLOOM_STRENGTH;
}

// Tone mapping (Reinhard)
vec3 toneMap(vec3 color) {
    if (!TONE_MAPPING) return color;
    
    color *= EXPOSURE;
    return color / (color + vec3(1.0));
}

// Color grading
vec3 colorGrade(vec3 color) {
    // Adjust saturation
    float lum = dot(color, vec3(0.2126, 0.7152, 0.0722));
    color = mix(vec3(lum), color, SATURATION);
    
    return color;
}

void main() {
    vec3 diffuse = texture2D(colortex0, vTexCoord).rgb;
    vec3 normal = texture2D(colortex1, vTexCoord).rgb * 2.0 - 1.0;
    vec4 data = texture2D(colortex2, vTexCoord);
    vec3 light = texture2D(colortex3, vTexCoord).rgb;
    float depth = texture2D(depthtex0, vTexCoord).r;
    
    // Reconstruct position
    vec4 clipPos = vec4(vTexCoord * 2.0 - 1.0, depth * 2.0 - 1.0, 1.0);
    vec4 viewPos = gbufferProjectionInverse * clipPos;
    viewPos /= viewPos.w;
    vec3 worldPos = (gbufferModelViewInverse * viewPos).xyz;
    
    // Calculate depth in world space
    float worldDepth = length(worldPos);
    
    // Sun lighting
    vec3 sunDir = normalize(sunPosition);
    vec3 sunColor = getSunColor(normal);
    float sunDot = max(dot(normal, sunDir), 0.0);
    
    // Simple shadow
    float shadow = texture2D(shadowtex0, vTexCoord).r;
    sunDot *= shadow;
    
    // Moon lighting
    vec3 moonDir = normalize(moonPosition);
    vec3 moonColor = getMoonColor();
    float moonDot = max(dot(normal, moonDir), 0.0);
    
    // Combine lighting
    vec3 finalColor = diffuse * (light + sunDot * sunColor + moonDot * moonColor * 0.3);
    
    // Apply volumetric fog
    finalColor = volumetricFog(finalColor, worldPos, worldDepth);
    
    // Apply rain effects
    if (rainStrength > 0.0) {
        vec3 wetColor = mix(finalColor, finalColor * 0.8, rainStrength * 0.3);
        finalColor = mix(finalColor, wetColor, rainStrength);
    }
    
    // Apply bloom
    finalColor = bloom(finalColor);
    
    // Tone mapping
    finalColor = toneMap(finalColor);
    
    // Color grading
    finalColor = colorGrade(finalColor);
    
    // Clamp to valid range
    finalColor = clamp(finalColor, 0.0, 1.0);
    
    gl_FragColor = vec4(finalColor, 1.0);
}
