#version 150

varying vec3 vPosition;
varying vec3 vNormal;
varying vec2 vTexCoord;
varying vec3 vColor;
varying float vLight;
varying float vBlockLight;
varying float vSkyLight;
varying vec3 vTangent;
varying vec3 vBitangent;

uniform sampler2D texture;
uniform sampler2D lightmap;
uniform sampler2D normals;

uniform float blockLightStrength;
uniform float skyLightStrength;

/* RENDERTARGETS: 0,1,2,3 */
layout(location = 0) out vec4 outDiffuse;
layout(location = 1) out vec4 outNormal;
layout(location = 2) out vec4 outData;
layout(location = 3) out vec4 outLight;

void main() {
    // Sample textures
    vec4 diffuse = texture2D(texture, vTexCoord) * vec4(vColor, 1.0);
    
    // Discard transparent pixels
    if (diffuse.a < 0.1) {
        discard;
    }
    
    // Normal mapping
    vec3 normal = normalize(texture2D(normals, vTexCoord).rgb * 2.0 - 1.0);
    normal = normalize(mat3(vTangent, vBitangent, vNormal) * normal);
    
    // Light calculation
    vec3 lightmapData = texture2D(lightmap, vec2(vBlockLight, vSkyLight)).rgb;
    float blockLight = lightmapData.r * blockLightStrength;
    float skyLight = lightmapData.g * skyLightStrength;
    
    // Output to G-Buffers
    outDiffuse = diffuse;
    outNormal = vec4(normalize(normal) * 0.5 + 0.5, 1.0);
    outData = vec4(vPosition, 1.0);
    outLight = vec4(blockLight, skyLight, 0.0, 1.0);
}
