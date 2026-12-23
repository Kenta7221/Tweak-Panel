package ui

import glsl "core:math/linalg/glsl"
import gl   "vendor:OpenGL"
import "core:fmt"

shaderSetf32 :: proc(id: u32, name: cstring, val: f32) {
	loc := gl.GetUniformLocation(id, name)
	if loc == -1 {
		fmt.eprintln("Failed to find uniform name", name)
		return
	}

	gl.Uniform1f(loc, val)
}

shaderSeti32 :: proc(id: u32, name: cstring, val: i32) {
	loc := gl.GetUniformLocation(id, name)
	if loc == -1 {
		fmt.eprintln("Failed to find uniform name", name)
		return
	}

	gl.Uniform1i(loc, val)
}


shaderSetVec2 :: proc(id: u32, name: cstring, val: glsl.vec2) {
	loc := gl.GetUniformLocation(id, name)
	if loc == -1 {
		fmt.eprintln("Failed to find uniform name", name)
		return
	}

	gl.Uniform2f(loc, val.x, val.y)
}

shaderSetVec3 :: proc(id: u32, name: cstring, val: glsl.vec3) {
	loc := gl.GetUniformLocation(id, name)
	if loc == -1 {
		fmt.eprintln("Failed to find uniform name", name)
		return
	}

	gl.Uniform3f(loc, val.x, val.y, val.z)
}

shaderSetMat4 :: proc(id: u32, name: cstring, mat: glsl.mat4) {
	loc := gl.GetUniformLocation(id, name)
	if loc == -1 {
		fmt.eprintln("Failed to find uniform name", name)
		return
	}

	mat := mat
	gl.UniformMatrix4fv(loc, 1, gl.FALSE, raw_data(&mat))
}
