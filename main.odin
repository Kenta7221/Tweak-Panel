package ui

import glsl "core:math/linalg/glsl"
import gl "vendor:OpenGL"
import "vendor:glfw"
import "core:fmt"

// Text
// Dynamic changes based on inputs
// Manipulating the values

main :: proc() {
    window, window_ok := init_window(WIDTH, HEIGHT, TITLE)
    if !window_ok do return
    defer delete_window(&window)

    input_state_init()

    update_and_draw(&window)
}

update_and_draw :: proc(w: ^Window) {
    checkbox := init_checkbox(glsl.vec2{WIDTH / 2, HEIGHT / 2}, glsl.vec2{100, 100})
    slider := init_slider(glsl.vec2{10, 110}, 200, 50, 100, 0, 1)
    defer {
        delete_checkbox(&checkbox)
        delete_slider(&slider)
    }

    dt: f32 = 0
    last_frame: f32 = 0
    for !glfw.WindowShouldClose(w.handle) {
        curr_frame := cast(f32)glfw.GetTime()
        dt = curr_frame - last_frame
        last_frame = curr_frame

        event_loop(&w.handle)

        // if glfw.GetKey(w.handle, glfw.KEY_ESCAPE) == glfw.PRESS {
        //     glfw.SetWindowShouldClose(w.handle, true)
        // }
        
        // if glfw.GetMouseButton(w.handle, glfw.MOUSE_BUTTON_LEFT) == glfw.PRESS {
        //     xpos, ypos := glfw.GetCursorPos(w.handle)

            // WORKS
            // is_collision := check_collision(
            //     checkbox,
            //     glsl.vec2{cast(f32)xpos, cast(f32)ypos}
            // )
            // if is_collision do checkbox.enable = !checkbox.enable

            // WORKS
        //     is_collision := check_collision(
        //         slider.thumb,
        //         glsl.vec2{cast(f32)xpos, cast(f32)ypos}
        //     )

        //     if is_collision {
        //         x := clamp(
        //             cast(f32)xpos - slider.thumb.size.x / 2,
        //             slider.track.pos.x,
        //             slider.track.pos.x + slider.track.size.x - slider.thumb.size.x
        //         )
        //         slider.thumb.pos.x = x
        //     } 
        // }
        
        // Draw function
		gl.ClearColor(0.1, 0.3, 0.3, 1.0)
		gl.Clear(gl.COLOR_BUFFER_BIT)

        draw_checkbox(checkbox, WIDTH, HEIGHT)
        draw_slider(slider, WIDTH, HEIGHT)

		glfw.SwapBuffers(w.handle)
		glfw.PollEvents()
	}
}
