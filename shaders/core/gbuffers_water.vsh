#version 150

varying vec3 vPosition;
varying vec3 vNormal;
varying vec2 vTexCoord;
varying vec3 vColor;
varying float vWaveHeight;
varying vec3 vTangent;
varying vec3 vBitangent;

attribute vec3 at_tangent;

uniform mat4 gbufferModelView;
uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferProjection;
uniform mat3 normalMatrix;

uniform float worldTime;
uniform vec3 cameraPosition;

float getWaveHeight(vec3 pos) {
    float time = worldTime * 0.05;
    float wave1 = sin(pos.x * 0.1 + time) * 0.3;
    float wave2 = cos(pos.z * 0.15 + time * 0.7) * 0.2;
    return wave1 + wave2;
}

void main() {
    // Apply wave animation to water
    vec3 vertexPos = gl_Vertex.xyz;
    vertexPos.y += getWaveHeight(vertexPos);
    
    gl_Position = gbufferProjection * (gbufferModelView * vec4(vertexPos, 1.0));
    
    vPosition = (gbufferModelViewInverse * (gbufferModelView * vec4(vertexPos, 1.0))).xyz;
    vTexCoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    
    // Normal mapping for water
    vNormal = normalize(normalMatrix * gl_Normal);
    vTangent = normalize(normalMatrix * at_tangent);
    vBitangent = normalize(cross(vNormal, vTangent));
    
    vColor = gl_Color.rgb;
    vWaveHeight = vertexPos.y;
    
    vec2 lmCoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
}
