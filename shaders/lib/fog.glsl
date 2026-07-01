// Fog and atmospheric effects

#ifndef FOG_GLSL
#define FOG_GLSL

// Linear fog
vec3 linearFog(vec3 color, float distance, float near, float far, vec3 fogColor) {
    float fog = (distance - near) / (far - near);
    fog = clamp(fog, 0.0, 1.0);
    return mix(color, fogColor, fog);
}

// Exponential fog
vec3 exponentialFog(vec3 color, float distance, float density, vec3 fogColor) {
    float fog = exp(-density * distance * distance);
    return mix(color, fogColor, 1.0 - fog);
}

// Volumetric fog calculation
vec3 volumetricFog(vec3 color, vec3 rayStart, vec3 rayEnd, vec3 lightDir, vec3 lightColor, int samples) {
    vec3 rayDelta = (rayEnd - rayStart) / float(samples);
    vec3 samplePoint = rayStart;
    
    vec3 fogColor = vec3(0.0);
    float transmittance = 1.0;
    
    for (int i = 0; i < samples; i++) {
        float density = 0.1;
        float sampleTransmittance = exp(-density * 0.1);
        
        // Light contribution at sample point
        float lightContribution = max(dot(normalize(lightDir), normalize(rayDelta)), 0.0);
        fogColor += transmittance * (1.0 - sampleTransmittance) * lightColor * lightContribution;
        
        transmittance *= sampleTransmittance;
        samplePoint += rayDelta;
    }
    
    return mix(color, fogColor, 1.0 - transmittance);
}

// Height-based fog
vec3 heightFog(vec3 color, float height, float fogHeight, float density, vec3 fogColor) {
    float fog = 1.0 - exp(-density * max(fogHeight - height, 0.0));
    fog = clamp(fog, 0.0, 1.0);
    return mix(color, fogColor, fog);
}

// Distance fog with color variation
vec3 distanceFog(vec3 color, float distance, vec3 skyColor, vec3 fogColor, float strength) {
    float fog = clamp(distance / 256.0, 0.0, 1.0);
    fogColor = mix(skyColor, fogColor, fog);
    return mix(color, fogColor, fog * strength);
}

#endif
