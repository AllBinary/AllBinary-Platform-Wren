// Generated Code Do Not Modify
// package org.platform.opengl

import "../../../allbinary_java" for JObject, JException, JR, RuntimeException
import "../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory" for PlatformTextureBaseFactory

class OpenGLTextureFactory is PlatformTextureBaseFactory {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLTextureFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  gluUtils { _gluUtils }
  gluUtils=(value) { _gluUtils = value }

  initFields_OpenGLTextureFactory() {
    _gluUtils = null
        _gluUtils = OpenGLGLUUtils.getInstance()
  }
    

    static getInstance() {
        return OpenGLTextureFactory.instance
    }
    

    construct new() {
    super()
    initFields_OpenGLTextureFactory()
    }
    

    load(gl, target, level, image, border, flip) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../javax/microedition/lcdui/Image" for Image
import "./OpenGLGLUUtils" for OpenGLGLUUtils

