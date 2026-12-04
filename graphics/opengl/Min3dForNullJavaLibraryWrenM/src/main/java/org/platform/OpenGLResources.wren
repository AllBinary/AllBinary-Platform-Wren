// Generated Code Do Not Modify
// package org.platform

import "../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class OpenGLResources is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_OpenGLResources() {
  }

  construct new() {
    super()
    initFields_OpenGLResources()
  }
    

    static getInstance() {
        return OpenGLResources.instance
    }
    

    init() {
    }
    

    isExcluded(name) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getIdentifier(name, defType, defPackage) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    openRawResource(id) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    openRawResourceFromName(resourceName) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getResourceAsStream(resourceName) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPackageName() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../java/io/InputStream" for InputStream

