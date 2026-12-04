// Generated Code Do Not Modify
// package org.allbinary.image.opengles

import "../../../../allbinary_java" for JObject, JException, JR

class OpenGLStrings is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  GL_ERROR_LABEL { _GL_ERROR_LABEL }
  GL_ERROR_LABEL=(value) { _GL_ERROR_LABEL = value }
  SET { _SET }
  SET=(value) { _SET = value }

  initFields_OpenGLStrings() {
    _GL_ERROR_LABEL = null
    _SET = null
        _GL_ERROR_LABEL = "GLError: "
        _SET = "set(GL10)"
  }

  construct new() {
    super()
    initFields_OpenGLStrings()
  }
    

    static getInstance() {
        return OpenGLStrings.instance
    }
}


