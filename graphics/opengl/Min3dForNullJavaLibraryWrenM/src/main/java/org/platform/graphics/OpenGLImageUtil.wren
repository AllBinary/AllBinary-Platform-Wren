// Generated Code Do Not Modify
// package org.platform.graphics

import "../../../allbinary_java" for JObject, JException, JR
import "../../../org/allbinary/image/opengles/OpenGLImageUtilBase" for OpenGLImageUtilBase

class OpenGLImageUtil is OpenGLImageUtilBase {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLImageUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_OpenGLImageUtil() {
  }

  construct new() {
    super()
    initFields_OpenGLImageUtil()
  }
    

    static getInstance() {
        return OpenGLImageUtil.instance
    }
}


