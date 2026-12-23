package ui

import gl   "vendor:OpenGL"
import glsl "core:math/linalg/glsl"
import      "core:fmt"
import      "core:os"

@(private="file")
CHECKBOX_COLOR :: glsl.vec3{1.0, 1.0, 1.0}

// TweakPanel :: struct {
//     width: i32,
//     height: i32,
//     title: string,
//     handle: glfw.WindowHandle
// }

Checkbox :: struct {
    shader: u32,
    enable: bool,
    using rect : Rectangle
}

init_checkbox :: proc(pos, size: glsl.vec2) -> (c: Checkbox) {
    c.rect = init_rectangle(pos, size, CHECKBOX_COLOR)

    shader, ok := gl.load_shaders_file("./shaders/checkbox.vs", "./shaders/checkbox.fs")
    if !ok {
        fmt.eprintln("Error while loading shaders for checkbox")
        os.exit(-1)
    }
    c.shader = shader
    return
}

draw_checkbox :: proc(c: Checkbox, width, height: f32) {
    gl.UseProgram(c.shader)

    shaderSetVec2(c.shader, "u_tl", c.pos)
    shaderSetVec2(c.shader, "u_br", c.size + c.pos)
    shaderSetVec3(c.shader, "u_color", CHECKBOX_COLOR)
    shaderSetVec2(c.shader, "u_resolution", glsl.vec2{WIDTH, HEIGHT})
    shaderSeti32(c.shader, "u_enable", cast(i32)c.enable)

    gl.BindVertexArray(c.vao)
    gl.DrawElements(gl.TRIANGLES, 6, gl.UNSIGNED_INT, nil)
    gl.BindVertexArray(0)

    gl.UseProgram(0)
}

delete_checkbox :: proc(c: ^Checkbox) {
    delete_rectangle(&c.rect)
}
