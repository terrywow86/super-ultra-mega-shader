#version 150

varying vec3 vPosition;
varying vec3 vNormal;
varying vec2 vTexCoord;
varying vec3 vColor;
varying float vLight;
varying vec3 vTangent;
varying vec3 vBitangent;

uniform sampler2D texture;
uniform sampler2D lightmap;

/* RENDERTARGETS: 0,1,2,3 */
layout(location = 0) out vec4 outDiffuse;
layout(location = 1) out vec4 outNormal;
layout(location = 2) out vec4 outData;
layout(location = 3) out vec4 outLight;

void main() {
    // Sample texture
    vec4 diffuse = texture2D(texture, vTexCoord) * vec4(vColor, 1.0);
    
    // Discard transparent
    if (diffuse.a < 0.1) {
        discard;
    }
    
    // Output buffers
    outDiffuse = diffuse;
    outNormal = vec4(normalize(vNormal) * 0.5 + 0.5, 1.0);
    outData = vec4(vPosition, 1.0);
    outLight = vec4(vLight, vLight, 0.0, 1.0);
}
