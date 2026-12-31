#version 450

layout(location = 0) in vec2 texcoord;
layout(location = 0) out vec4 fragColor;
layout(set = 0, binding = 0) uniform sampler2D inputTexture;

layout(constant_id = 0) const float grainAmount = 0.05;
layout(constant_id = 1) const float grainSize = 1.0;

// everyone uses some version of this for pseudo-random numbers
float random(vec2 st) {
    return fract(sin(dot(st, vec2(12.9898, 78.233))) * 43758.5453123);
}
void main() {
    vec4 color = texture(inputTexture, texcoord).rgba;
    float grain = (random(texcoord.xy));

    // TODO pretty sure this is just random math i need to clean up
    color.rgba += grain * grainAmount * grainSize;

    fragColor = color;
}
