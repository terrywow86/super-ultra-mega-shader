// Shadow mapping and calculations

#ifndef SHADOWS_GLSL
#define SHADOWS_GLSL

// PCF (Percentage Closer Filtering) for soft shadows
float pcfShadow(sampler2D shadowMap, vec2 shadowCoord, float depth, float bias) {
    float shadow = 0.0;
    vec2 texelSize = 1.0 / vec2(textureSize(shadowMap, 0));
    
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            float pcfDepth = texture(shadowMap, shadowCoord + vec2(x, y) * texelSize).r;
            shadow += depth - bias > pcfDepth ? 1.0 : 0.0;
        }
    }
    
    return shadow / 9.0;
}

// Poisson disk sampling for smoother shadows
const vec2 poissonDisk[16] = vec2[](
    vec2(-0.94201624, -0.39906216),
    vec2(0.94558609, -0.76890725),
    vec2(-0.094184101, -0.92938870),
    vec2(0.34495938, 0.29387760),
    vec2(-0.91588581, 0.45771432),
    vec2(-0.81544232, -0.87912464),
    vec2(-0.38277543, 0.27676845),
    vec2(0.97484398, 0.75648379),
    vec2(0.44323325, -0.97511554),
    vec2(0.53742981, -0.47373420),
    vec2(-0.26496911, -0.41893023),
    vec2(0.79197514, 0.19090121),
    vec2(-0.24188840, 0.99706507),
    vec2(-0.81409955, 0.91437590),
    vec2(0.19984126, 0.78641367),
    vec2(0.14383161, -0.14100790)
);

float poissonPCFShadow(sampler2D shadowMap, vec2 shadowCoord, float depth, float bias, float spread) {
    float shadow = 0.0;
    
    for (int i = 0; i < 16; i++) {
        float pcfDepth = texture(shadowMap, shadowCoord + poissonDisk[i] * spread).r;
        shadow += depth - bias > pcfDepth ? 1.0 : 0.0;
    }
    
    return shadow / 16.0;
}

// Calculate shadow bias based on normal and light direction
float getShadowBias(vec3 normal, vec3 lightDir) {
    float bias = max(0.05 * (1.0 - dot(normal, lightDir)), 0.005);
    return bias;
}

// Variance Shadow Mapping
float varianceShadow(sampler2D shadowMap, vec2 shadowCoord, float depth) {
    vec2 moments = texture(shadowMap, shadowCoord).rg;
    
    if (depth <= moments.x) return 1.0;
    
    float variance = moments.y - moments.x * moments.x;
    variance = max(variance, 0.00002);
    
    float d = depth - moments.x;
    float pMax = variance / (variance + d * d);
    
    return pMax;
}

#endif
