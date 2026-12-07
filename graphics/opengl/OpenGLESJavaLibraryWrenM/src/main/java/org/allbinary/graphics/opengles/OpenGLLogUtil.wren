// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

import "../../../../allbinary_java" for JObject, JException, JR

class OpenGLLogUtil is JObject {
  javaClassName { "org.allbinary.graphics.opengles.OpenGLLogUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLLogUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  MAX_TEXTURE { _MAX_TEXTURE }
  MAX_TEXTURE=(value) { _MAX_TEXTURE = value }
  LOG_ERROR { _LOG_ERROR }
  LOG_ERROR=(value) { _LOG_ERROR = value }
  IMAGE { _IMAGE }
  IMAGE=(value) { _IMAGE = value }

  initZeroes_OpenGLLogUtil() {
    _MAX_TEXTURE = null
    _LOG_ERROR = null
    _IMAGE = null
  }
  initFields_OpenGLLogUtil() {
        _MAX_TEXTURE = " Max Texture Size: "
        _LOG_ERROR = "logError"
        _IMAGE = " Image: "
  }

  construct new() {
    initZeroes_OpenGLLogUtil()
    super()
    initFields_OpenGLLogUtil()
  }
    

    static getInstance() {
        return OpenGLLogUtil.instance
    }
    

    logError(gl) {
        var error = gl.glGetError()
        if ((error != GL10.GL_NO_ERROR)) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            if ((error == 1281)) {
                stringBuffer.append(_MAX_TEXTURE)
                var maxTextureSize = List.filled(1, 0)
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            }
            if ((error == 1280)) {
                PreLogUtil.put(JR.objectString(stringBuffer), this, OpenGLStrings.getInstance().SET)
            } else {
                ForcedLogUtil.log(JR.objectString(stringBuffer), this)
            }
        }
    }
    

    logError(gl, image) {
        var error = gl.glGetError()
        if ((error != GL10.GL_NO_ERROR)) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            if ((error == 1281)) {
                stringBuffer.append(_MAX_TEXTURE)
                var maxTextureSize = List.filled(1, 0)
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            }
            stringBuffer.append(_IMAGE)
            stringBuffer.append(JR.objectString(image))
            PreLogUtil.put(JR.objectString(stringBuffer), this, _LOG_ERROR)
        }
    }
}

import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/image/opengles/OpenGLStrings" for OpenGLStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil

