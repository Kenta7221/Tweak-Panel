#version 330 core

in vec2 pos;

uniform vec2 u_tl; // top left
uniform vec2 u_br; // bottom right
uniform vec2 u_resolution;
uniform vec3 u_color;
uniform int  u_enable;

out vec4 FragColor;

const float thickness = 10.0;
const float space = 10.0;

void main() {
    vec2 d = min(pos - u_tl, u_br - pos);
    float edgeDist = min(d.x, d.y);

    bool border = edgeDist >= 0.0 && edgeDist <= thickness;
    bool inner  = edgeDist >= thickness + space;

    if (!border && !inner || !border && inner && u_enable == 1) {
        discard;
    }

    FragColor = vec4(u_color, 1.0);
}
