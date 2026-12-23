#version 330 core

layout (location = 0) in vec2 quad;

uniform vec2 u_tl; // top left
uniform vec2 u_br; // bottom right
uniform vec2 u_resolution;

out vec2 pos;

void main() {
    pos = mix(u_tl, u_br, quad);

    vec2 ndc = (pos / u_resolution) * 2.0 - 1.0;
    ndc.y = -ndc.y;

    gl_Position = vec4(ndc, 0.0, 1.0);
}
