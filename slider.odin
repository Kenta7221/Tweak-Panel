package ui

import gl   "vendor:OpenGL"
import glsl "core:math/linalg/glsl"
import      "core:fmt"
import      "core:os"

@(private="file")
THUMB_COLOR :: glsl.vec3{1.0, 0.0, 0.0}

@(private="file")
TRACK_COLOR :: glsl.vec3{0.0, 1.0, 0.0}

Slider :: struct {
    thumb: Rectangle,
    track: Rectangle,

    lval: f32,
    hval: f32,
    curr_val: f32,
    
    shader: u32
}

init_slider :: proc(
    pos: glsl.vec2,
    track_width, thumb_width, height: f32,
    lval, hval: f32, curr_val: f32 = 0
) -> (s: Slider) {
    s.thumb = init_rectangle(pos, glsl.vec2{thumb_width, height}, THUMB_COLOR)
    s.track = init_rectangle(pos, glsl.vec2{track_width, height}, TRACK_COLOR)
    if s.curr_val == 0 do s.curr_val = lval

    shader, ok := gl.load_shaders_file("./shaders/slider.vs", "./shaders/slider.fs")
    if !ok {
        fmt.eprintln("Error while loading shaders for slider")
        os.exit(-1)
    }
    s.shader = shader

    return
}

draw_slider :: proc(s: Slider, width, height: f32) {
    gl.UseProgram(s.shader)
    shaderSetVec2(s.shader, "u_resolution", glsl.vec2{WIDTH, HEIGHT})

    // Track
    shaderSetVec2(s.shader, "u_tl", s.track.pos)
    shaderSetVec2(s.shader, "u_br", s.track.size + s.track.pos)
    shaderSetVec3(s.shader, "u_color", TRACK_COLOR)
    gl.BindVertexArray(s.track.vao)
    gl.DrawElements(gl.TRIANGLES, 6, gl.UNSIGNED_INT, nil)
    gl.BindVertexArray(0)

    // Thumb
    shaderSetVec2(s.shader, "u_tl", s.thumb.pos)
    shaderSetVec2(s.shader, "u_br", s.thumb.size + s.thumb.pos)
    shaderSetVec3(s.shader, "u_color", THUMB_COLOR)
    gl.BindVertexArray(s.thumb.vao)
    gl.DrawElements(gl.TRIANGLES, 6, gl.UNSIGNED_INT, nil)
    gl.BindVertexArray(0)

    gl.UseProgram(0)
}

delete_slider :: proc(s: ^Slider) {
    delete_rectangle(&s.track)
    delete_rectangle(&s.thumb)
}
