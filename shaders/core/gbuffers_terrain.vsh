#version 150

#define LIGHT_SIZE 1.0

varying vec3 vPosition;
varying vec3 vNormal;
varying vec2 vTexCoord;
varying vec3 vColor;
varying float vLight;
varying float vBlockLight;
varying float vSkyLight;
varying vec3 vTangent;
varying vec3 vBitangent;

attribute vec4 mc_Entity;
attribute vec3 at_tangent;

uniform mat4 gbufferModelView;
uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferProjection;
uniform mat3 normalMatrix;

uniform float far;
uniform float near;

void main() {
    // Basic vertex transformation
    gl_Position = gbufferProjection * (gbufferModelView * vec4(gl_Vertex.xyz, 1.0));
    
    // World position
    vPosition = (gbufferModelViewInverse * (gbufferModelView * vec4(gl_Vertex.xyz, 1.0))).xyz;
    
    // Texture coordinates
    vTexCoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    
    // Normal mapping
    vNormal = normalize(normalMatrix * gl_Normal);
    vTangent = normalize(normalMatrix * at_tangent);
    vBitangent = normalize(cross(vNormal, vTangent));
    
    // Vertex color and lighting
    vColor = gl_Color.rgb;
    
    // Light levels from texture coordinates
    vec2 lmCoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    vBlockLight = lmCoord.x;
    vSkyLight = lmCoord.y;
    vLight = max(vBlockLight, vSkyLight);
}
