// Water-specific calculations

#ifndef WATER_GLSL
#define WATER_GLSL

// Water normal calculation from height
vec3 calculateWaterNormal(vec3 pos, float time) {
    float scale = 0.1;
    float h = sin(pos.x * scale + time) * 0.5 + sin(pos.z * scale + time * 0.7) * 0.5;
    
    float dx = cos(pos.x * scale + time) * scale;
    float dz = cos(pos.z * scale + time * 0.7) * scale * 0.7;
    
    vec3 normal = normalize(vec3(-dx, 1.0, -dz));
    return normal;
}

// Fresnel for water
float waterFresnel(vec3 normal, vec3 viewDir) {
    float f0 = 0.02; // Water's base reflectivity
    float cosTheta = max(dot(normal, viewDir), 0.0);
    return f0 + (1.0 - f0) * pow(1.0 - cosTheta, 5.0);
}

// Caustic pattern generator
float generateCaustics(vec3 pos, float time) {
    float caustic1 = sin(pos.x * 0.3 + time) * sin(pos.z * 0.3 - time * 0.5);
    float caustic2 = sin(pos.x * 0.5 - time * 0.3) * sin(pos.z * 0.5 + time);
    float caustic3 = sin(pos.x * 0.2 + time * 0.7) * sin(pos.z * 0.2 + time * 0.4);
    
    return (caustic1 + caustic2 + caustic3) * 0.33 + 0.5;
}

// Wave height calculation
float waveHeight(vec3 pos, float time) {
    float wave1 = sin(pos.x * 0.1 + time * 0.05) * 0.3;
    float wave2 = cos(pos.z * 0.15 - time * 0.03) * 0.2;
    float wave3 = sin((pos.x + pos.z) * 0.08 + time * 0.02) * 0.15;
    return wave1 + wave2 + wave3;
}

// Water color gradient
vec3 getWaterColor(float depth, vec3 sunColor) {
    // Shallow water is lighter
    vec3 shallowColor = mix(vec3(0.2, 0.6, 0.8), sunColor, 0.3);
    // Deep water is darker
    vec3 deepColor = vec3(0.0, 0.2, 0.4);
    
    float depthFactor = saturate(depth / 10.0);
    return mix(shallowColor, deepColor, depthFactor);
}

#endif
