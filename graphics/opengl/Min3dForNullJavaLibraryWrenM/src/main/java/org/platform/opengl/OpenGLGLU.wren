// Generated Code Do Not Modify
// package org.platform.opengl

import "../../../allbinary_java" for JObject, JException, JR, RuntimeException

class OpenGLGLU is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLGLU.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_OpenGLGLU() {
  }

  construct new() {
    super()
    initFields_OpenGLGLU()
  }
    

    static getInstance() {
        return OpenGLGLU.instance
    }
    

    gluLookAt(gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    gluProject(gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    gluUnProject(gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    glFrustumf(gl, lt, rt, btm, top, zNear, zFar) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../javax/microedition/khronos/opengles/GL10" for GL10

