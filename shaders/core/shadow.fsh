#version 150

varying vec3 vPosition;
varying vec2 vTexCoord;

uniform sampler2D texture;
uniform float alphaTestRef;

void main() {
    vec4 diffuse = texture2D(texture, vTexCoord);
    
    // Alpha test for proper shadow casting
    if (diffuse.a < alphaTestRef) {
        discard;
    }
    
    // Output depth (handled by depth test)
    gl_FragDepth = gl_FragCoord.z;
}
