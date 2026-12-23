package ui

import gl   "vendor:OpenGL"
import      "vendor:glfw"
import      "core:fmt"

WIDTH :: 1920
HEIGHT :: 1080
TITLE :: "Hello Window"

Window :: struct {
    width  : i32,
    height : i32,
    title  : cstring,
    handle : glfw.WindowHandle
}

init_window :: proc(
    width  : i32 = WIDTH,
    height : i32 = HEIGHT,
    title  : cstring = TITLE
) -> (w: Window, ok: bool) {
    // Init GLFW and OpenGL
    glfw.Init();
    glfw.WindowHint(glfw.CONTEXT_VERSION_MAJOR, 3)
    glfw.WindowHint(glfw.CONTEXT_VERSION_MINOR, 3)
    glfw.WindowHint(glfw.OPENGL_PROFILE, glfw.OPENGL_CORE_PROFILE)

    w.handle = glfw.CreateWindow(width, height, title, nil, nil)
    if w.handle == nil {
        ok = false
        fmt.eprintln("Failed to initialize GLFW")
        glfw.Terminate()
        return
    }
    w.width = width
    w.height = height
    w.title = title
    
    glfw.MakeContextCurrent(w.handle)

    gl.load_up_to(3, 3, glfw.gl_set_proc_address)
    gl.Viewport(0, 0, WIDTH, HEIGHT)

    // Set Callbacks
    glfw.MakeContextCurrent(w.handle)
    glfw.SetKeyCallback(w.handle, key_callback)
    glfw.SetMouseButtonCallback(w.handle, mouse_button_callback)
    gl.Viewport(0, 0, WIDTH, HEIGHT)
    
    ok = true
    return
}

delete_window :: proc(w: ^Window) {
    glfw.Terminate()
}
