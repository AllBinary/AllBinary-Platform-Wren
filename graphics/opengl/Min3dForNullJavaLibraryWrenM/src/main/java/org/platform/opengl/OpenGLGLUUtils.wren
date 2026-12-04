// Generated Code Do Not Modify
// package org.platform.opengl

import "../../../allbinary_java" for JObject, JException, JR, RuntimeException

class OpenGLGLUUtils is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLGLUUtils.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_OpenGLGLUUtils() {
  }

  construct new() {
    super()
    initFields_OpenGLGLUUtils()
  }
    

    static getInstance() {
        return OpenGLGLUUtils.instance
    }
    

    makeByteBuffer(bmp, flip) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    texImage2D(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) {
        if ((true) && (jp2 is String) && (jp3 is Num) && (jp4 is Num) && (jp5 is Bool) && (true) && (jp7 is Num) && (jp8 is Bool)) return this.texImage2D_jo1(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8)
        return this.texImage2D_jo2(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8)
    }

    texImage2D_jo1(gl, glVersion, target, level, generateMipMap, openGLESImage, border, flip) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    texImage2D_jo2(gl, glVersion, target, level, generateMipMap, bitmap, border, flip) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../java/nio/ByteBuffer" for ByteBuffer
import "../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../org/allbinary/graphics/OpenGLBitmap" for OpenGLBitmap
import "../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage

