// Common utility functions for shader pack

#ifndef COMMON_GLSL
#define COMMON_GLSL

// Constants
const float PI = 3.14159265359;
const float TAU = 6.28318530718;
const float GOLDEN_RATIO = 1.61803398875;

// Utility functions
float linearize(float depth, float near, float far) {
    return 2.0 * near * far / (far + near - (2.0 * depth - 1.0) * (far - near));
}

vec3 linearizeDepth(float depth, float near, float far) {
    float linear = linearize(depth, near, far);
    return vec3(linear / far);
}

float saturate(float x) {
    return clamp(x, 0.0, 1.0);
}

vec3 saturate(vec3 v) {
    return clamp(v, 0.0, 1.0);
}

vec2 saturate(vec2 v) {
    return clamp(v, 0.0, 1.0);
}

// Fast inverse square root
float invSqrt(float x) {
    return 1.0 / sqrt(x);
}

// Smooth step with better control
float smootherstep(float a, float b, float t) {
    t = saturate((t - a) / (b - a));
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0);
}

// Distance functions
float distanceToPoint(vec3 p1, vec3 p2) {
    return length(p1 - p2);
}

// Angle between two vectors
float angleBetween(vec3 a, vec3 b) {
    return acos(dot(normalize(a), normalize(b)));
}

// Fresnel effect
float fresnel(float f0, vec3 normal, vec3 viewDir) {
    float dot_product = max(dot(normal, viewDir), 0.0);
    return f0 + (1.0 - f0) * pow(1.0 - dot_product, 5.0);
}

// Convert RGB to luminance
float luminance(vec3 color) {
    return dot(color, vec3(0.2126, 0.7152, 0.0722));
}

// Convert RGB to HSV
vec3 rgbToHsv(vec3 c) {
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));
    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

// Convert HSV to RGB
vec3 hsvToRgb(vec3 c) {
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

#endif
