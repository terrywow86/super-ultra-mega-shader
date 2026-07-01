// Advanced lighting calculations

#ifndef LIGHTING_GLSL
#define LIGHTING_GLSL

#include "/lib/common.glsl"

// Physical-based lighting constants
const float PI = 3.14159265359;

// Fresnel-Schlick approximation
vec3 fresnelSchlick(float cosTheta, vec3 f0) {
    return f0 + (1.0 - f0) * pow(max(1.0 - cosTheta, 0.0), 5.0);
}

// GGX distribution
float ggxDistribution(float nDotH, float roughness) {
    float a = roughness * roughness;
    float a2 = a * a;
    float nDotH2 = nDotH * nDotH;
    float denom = nDotH2 * (a2 - 1.0) + 1.0;
    return a2 / (PI * denom * denom);
}

// Schlick geometry function
float schlickGeometry(float nDotV, float roughness) {
    float r = roughness + 1.0;
    float k = (r * r) / 8.0;
    float denom = nDotV * (1.0 - k) + k;
    return nDotV / denom;
}

// Geometry smith
float geometrySmith(float nDotV, float nDotL, float roughness) {
    float ggx2 = schlickGeometry(nDotV, roughness);
    float ggx1 = schlickGeometry(nDotL, roughness);
    return ggx1 * ggx2;
}

// Cook-Torrance BRDF
vec3 cookTorrance(vec3 lightDir, vec3 viewDir, vec3 normal, vec3 albedo, float metallic, float roughness) {
    vec3 h = normalize(lightDir + viewDir);
    
    float nDotV = max(dot(normal, viewDir), 0.0);
    float nDotL = max(dot(normal, lightDir), 0.0);
    float nDotH = max(dot(normal, h), 0.0);
    float lDotH = max(dot(lightDir, h), 0.0);
    
    // Cook-Torrance BRDF
    vec3 f0 = mix(vec3(0.04), albedo, metallic);
    vec3 F = fresnelSchlick(lDotH, f0);
    
    float NDF = ggxDistribution(nDotH, roughness);
    float G = geometrySmith(nDotV, nDotL, roughness);
    
    vec3 kS = F;
    vec3 kD = (vec3(1.0) - kS) * (1.0 - metallic);
    
    vec3 specular = (NDF * G * F) / max(4.0 * nDotV * nDotL, 0.001);
    vec3 diffuse = kD * albedo / PI;
    
    return (diffuse + specular) * nDotL;
}

// Lambert diffuse
vec3 lambert(vec3 lightDir, vec3 normal, vec3 albedo) {
    float nDotL = max(dot(normal, lightDir), 0.0);
    return albedo * nDotL / PI;
}

// Phong specular
vec3 phong(vec3 lightDir, vec3 viewDir, vec3 normal, vec3 specularColor, float shininess) {
    vec3 r = reflect(-lightDir, normal);
    float spec = pow(max(dot(viewDir, r), 0.0), shininess);
    return specularColor * spec;
}

// Ambient lighting
vec3 ambientLight(vec3 albedo, float ambientIntensity) {
    return albedo * ambientIntensity;
}

#endif
