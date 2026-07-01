#version 150

varying vec3 vPosition;
varying vec2 vTexCoord;

uniform mat4 gbufferModelView;
uniform mat4 gbufferModelViewInverse;
uniform mat4 shadowProjection;
uniform mat4 shadowModelView;

void main() {
    vTexCoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    
    // Shadow space transformation
    gl_Position = shadowProjection * (shadowModelView * vec4(gl_Vertex.xyz, 1.0));
    vPosition = gl_Vertex.xyz;
}
