#version 150

varying vec3 vPosition;
varying vec3 vNormal;
varying vec2 vTexCoord;
varying vec3 vColor;
varying float vWaveHeight;
varying vec3 vTangent;
varying vec3 vBitangent;

uniform sampler2D texture;
uniform sampler2D lightmap;
uniform sampler2D normalMap;

uniform float worldTime;
uniform bool WATER_REFLECTIONS;
uniform bool WATER_CAUSTICS;
uniform float WATER_TRANSPARENCY;

/* RENDERTARGETS: 0,1,2,3 */
layout(location = 0) out vec4 outDiffuse;
layout(location = 1) out vec4 outNormal;
layout(location = 2) out vec4 outData;
layout(location = 3) out vec4 outLight;

// Caustics pattern
float generateCaustics(vec3 pos) {
    float time = worldTime * 0.01;
    float caustic1 = sin(pos.x * 0.5 + time) * sin(pos.z * 0.5 + time);
    float caustic2 = cos(pos.x * 0.3 + time * 0.7) * cos(pos.z * 0.3 + time * 0.7);
    return (caustic1 + caustic2) * 0.5 + 0.5;
}

void main() {
    // Water color with transparency
    vec3 waterColor = mix(vec3(0.0, 0.3, 0.6), vec3(0.1, 0.5, 0.8), 0.6);
    
    // Add caustics if enabled
    if (WATER_CAUSTICS) {
        float caustics = generateCaustics(vPosition);
        waterColor += vec3(caustics * 0.1);
    }
    
    vec4 diffuse = vec4(waterColor, WATER_TRANSPARENCY);
    
    // Animated normal map for water movement
    float time = worldTime * 0.05;
    vec2 uv1 = vTexCoord + vec2(time * 0.1, time * 0.05);
    vec2 uv2 = vTexCoord + vec2(-time * 0.05, time * 0.1);
    
    vec3 normal1 = normalize(texture2D(normalMap, uv1).rgb * 2.0 - 1.0);
    vec3 normal2 = normalize(texture2D(normalMap, uv2).rgb * 2.0 - 1.0);
    vec3 normal = normalize(mix(normal1, normal2, 0.5));
    
    normal = normalize(mat3(vTangent, vBitangent, vNormal) * normal);
    
    outDiffuse = diffuse;
    outNormal = vec4(normalize(normal) * 0.5 + 0.5, 1.0);
    outData = vec4(vPosition, 1.0);
    outLight = vec4(0.8, 0.8, 0.0, 1.0);
}
