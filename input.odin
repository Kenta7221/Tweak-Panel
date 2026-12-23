#+feature dynamic-literals
package ui

import gl "vendor:OpenGL"
import    "vendor:glfw"
import    "core:math/linalg/glsl"
import    "base:runtime"
import "core:fmt"

KeyPress :: struct {
	current: bool,
	previous: bool
}

// Mouse :: struct {
//     last_pos    : glsl.vec2,
//     scroll      : f32,
//     first_mouse : bool
// }

Input_State :: struct {
	keys           : map[i32]KeyPress,
    // using mouse    : Mouse,
	// wireframe_mode : bool
}

input_handler: Input_State

input_state_init :: proc() {
	input_handler.keys = {
		glfw.KEY_ESCAPE        = {false, false}, // Close window
        glfw.MOUSE_BUTTON_LEFT = {false, false}  
	}

    // input_handler.last_pos = glsl.vec2{WIDTH / 2, HEIGHT / 2}
    // input_handler.first_mouse = true

    // input_handler.wireframe_mode = false
}

event_loop :: proc(handle: ^glfw.WindowHandle) {
    for key, &state in input_handler.keys {
		switch key {
		case glfw.KEY_ESCAPE:
			if !state.current do break
			glfw.SetWindowShouldClose(handle^, true)
        case glfw.MOUSE_BUTTON_LEFT:
            if !state.current do break
            
            if !state.previous { // Checkbox
                // fmt.println("Mouse button press")
	        } else { // Slider
                // fmt.println("Mouse button drag")
            }
        }

        state.previous = state.current
    }

    // xpos_in, ypos_in := glfw.GetCursorPos(handle^)
    // xpos: f32 = cast(f32)xpos_in
    // ypos: f32 = cast(f32)ypos_in

    // if input_handler.first_mouse {
    //     input_handler.last_pos.x = xpos
    //     input_handler.last_pos.y = ypos
    //     input_handler.first_mouse = false
    // }

    // if xpos == input_handler.last_pos.x && ypos == input_handler.last_pos.y do return

    // xoffset := xpos - input_handler.last_pos.x
    // yoffset := input_handler.last_pos.y - ypos

    // input_handler.last_pos.x = xpos
    // input_handler.last_pos.y = ypos
    
    // process_mouse_movement(camera, xoffset, yoffset)
}

mouse_button_callback :: proc "c" (window: glfw.WindowHandle, button, action, mods: i32) {
	// It's not technically keys but I'm too lazy to create to seperate
	// for loops for keyboard and mouse
	if state, ok :=  input_handler.keys[button]; ok {
		if action == glfw.PRESS {
			state.current = true
		} else if action == glfw.RELEASE {
			state.current = false
		}
		input_handler.keys[button] = state
		return
	}
}

key_callback :: proc "c" (handle: glfw.WindowHandle, key, scancode, action, mods: i32) {
	if state, ok := input_handler.keys[key]; ok {
		if action == glfw.PRESS {
			state.current = true
		} else if action == glfw.RELEASE {
			state.current = false
		}
		input_handler.keys[key] = state
		return
	}

	context = runtime.default_context()
    fmt.println(key)
	key_name := glfw.GetKeyName(key, scancode)
}
