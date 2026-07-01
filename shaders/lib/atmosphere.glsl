// Atmospheric effects and sky rendering

#ifndef ATMOSPHERE_GLSL
#define ATMOSPHERE_GLSL

#include "/lib/common.glsl"

const float PI = 3.14159265359;

// Rayleigh scattering coefficient
const vec3 rayleigh = vec3(5.5e-6, 13.0e-6, 22.4e-6);

// Mie scattering coefficient
const float mie = 21e-6;

// Molecular density at sea level
const float molecularDensity = 2.545e25;

// Calculate sky color using atmospheric scattering
vec3 atmosphericScattering(vec3 rayDir, vec3 sunDir, vec3 sunColor) {
    float sunDot = dot(rayDir, sunDir);
    float sunAngle = acos(sunDot);
    
    // Rayleigh scattering
    float rayleighPhase = (3.0 / (16.0 * PI)) * (1.0 + sunDot * sunDot);
    vec3 rayleighScatter = rayleigh * rayleighPhase;
    
    // Mie scattering
    float miePhase = (3.0 / (8.0 * PI)) * ((1.0 - 0.76 * 0.76) * (1.0 + sunDot * sunDot)) / (pow(1.0 + 0.76 * 0.76 - 2.0 * 0.76 * sunDot, 1.5) * (2.0 + 0.76 * 0.76));
    vec3 mieScatter = mie * miePhase * sunColor;
    
    return rayleighScatter + mieScatter;
}

// Sky color gradient
vec3 skyGradient(vec3 rayDir, float time) {
    // Time-based sky color
    float t = mod(time, 24000.0) / 24000.0;
    
    vec3 skyColor = vec3(0.5, 0.7, 1.0); // Default daytime sky
    
    // Sunrise (0.0 - 0.25)
    if (t < 0.25) {
        float sunrise = t / 0.25;
        vec3 sunriseColor = mix(vec3(0.2, 0.1, 0.3), vec3(1.0, 0.6, 0.2), sunrise);
        skyColor = mix(vec3(0.2, 0.1, 0.3), sunriseColor, sunrise);
    }
    // Day (0.25 - 0.5)
    else if (t < 0.5) {
        skyColor = mix(vec3(1.0, 0.6, 0.2), vec3(0.5, 0.7, 1.0), (t - 0.25) / 0.25);
    }
    // Sunset (0.5 - 0.75)
    else if (t < 0.75) {
        float sunset = (t - 0.5) / 0.25;
        skyColor = mix(vec3(0.5, 0.7, 1.0), vec3(1.0, 0.4, 0.1), sunset);
    }
    // Night (0.75 - 1.0)
    else {
        skyColor = vec3(0.05, 0.05, 0.15);
    }
    
    // Add vertical gradient
    float verticalGradient = rayDir.y * 0.5 + 0.5;
    return mix(vec3(0.2, 0.3, 0.4), skyColor, verticalGradient);
}

// Horizon line effect
float horizonEffect(vec3 rayDir) {
    float horizon = abs(rayDir.y);
    return smoothstep(0.0, 0.1, horizon);
}

// Cloud-like procedural pattern
float cloudPattern(vec2 uv, float time) {
    vec2 p = uv;
    float n = 0.0;
    
    for (int i = 0; i < 4; i++) {
        float f = pow(2.0, float(i));
        n += sin(p.x * f + time * 0.1) * sin(p.y * f + time * 0.15) / f;
    }
    
    return n * 0.5 + 0.5;
}

#endif
