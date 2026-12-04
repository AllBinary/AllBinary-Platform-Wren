/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.os

import "../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

//NoPlatform
class SystemProperties is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = SystemProperties.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_SystemProperties() {
  }
    

    static getInstance() {
        return SystemProperties.instance
    }
    

    construct new() {
    super()
    initFields_SystemProperties()
    }
    

    getName() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getArch() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getVersion() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getUserHomePath() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}


