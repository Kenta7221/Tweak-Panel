package ui

import gl   "vendor:OpenGL"
import glsl "core:math/linalg/glsl"
import "core:fmt"

Rectangle :: struct {
    pos        : glsl.vec2,
    size       : glsl.vec2,
    color: glsl.vec3,

    vertices : [8]f32,
    indices  : [6]u32,

    vao      : u32,
    vbo      : u32,
    ebo      : u32,
}

init_rectangle :: proc(pos, size: glsl.vec2, color: glsl.vec3) -> Rectangle {
    vertices := [8]f32{
        1, 0,  // top right
        1, 1,  // bottom right
        0, 1,  // bottom left
        0, 0,  // top left
    }

    indices := [6]u32{
        0, 1, 3,
        1, 2, 3,
    }

    vao, vbo, ebo: u32
    gl.GenVertexArrays(1, &vao)
    gl.GenBuffers(1, &vbo)
    gl.GenBuffers(1, &ebo)

    gl.BindVertexArray(vao)

    gl.BindBuffer(gl.ARRAY_BUFFER, vbo)
    gl.BufferData(gl.ARRAY_BUFFER, size_of(vertices), &vertices[0], gl.STATIC_DRAW)

    gl.VertexAttribPointer(0, 2, gl.FLOAT, gl.FALSE, 2 * size_of(f32), 0)
    gl.EnableVertexAttribArray(0)

    gl.BindBuffer(gl.ELEMENT_ARRAY_BUFFER, ebo)
    gl.BufferData(gl.ELEMENT_ARRAY_BUFFER, size_of(indices), &indices[0], gl.STATIC_DRAW)

    gl.BindVertexArray(0)
    gl.BindBuffer(gl.ARRAY_BUFFER, 0)

    return Rectangle {
        pos = pos,
        size = size,
        color = color,
        vertices = vertices,
        indices  = indices,
        vbo      = vbo,
        ebo      = ebo,
        vao      = vao
    }
}

check_collision :: proc(r: Rectangle, pos: glsl.vec2) -> bool {
    on_x_axis := !(pos.x < r.pos.x || pos.x > r.pos.x + r.size.x)
    if !on_x_axis do return false

    on_y_axis := !(pos.y < r.pos.y || pos.y > r.pos.y + r.size.y)
    if !on_y_axis do return false

    return true
}

delete_rectangle :: proc(r: ^Rectangle) {
    gl.DeleteVertexArrays(1, &r.vao)
	gl.DeleteBuffers(1, &r.vbo)
	gl.DeleteBuffers(1, &r.ebo)
}
