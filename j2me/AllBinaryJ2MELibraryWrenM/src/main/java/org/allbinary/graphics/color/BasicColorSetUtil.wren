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
// package org.allbinary.graphics.color

import "../../../../allbinary_java" for JObject, JException, JR

class BasicColorSetUtil is JObject {
  javaClassName { "org.allbinary.graphics.color.BasicColorSetUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicColorSetUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_BasicColorSetUtil() {
  }
  initFields_BasicColorSetUtil() {
  }
    

    static getInstance() {
        return BasicColorSetUtil.instance
    }
    
    construct new() {
    initZeroes_BasicColorSetUtil()
        super()
        initFields_BasicColorSetUtil()
    }
    

    setBasicColorP(graphics, basicColor) {
        graphics.setColor(JR.intValue(basicColor))
    }
    

    setBasicColorP3(graphics, basicColor, value) {
        graphics.setColor(value)
    }
}


