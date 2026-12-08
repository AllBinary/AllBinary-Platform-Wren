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
// package org.allbinary.canvas

import "../../../allbinary_java" for JObject, JException, JR
import "./BaseGameStatistics" for BaseGameStatistics

//ActualPlatform
class GameStatisticsFactory is BaseGameStatistics {
  javaClassName { "org.allbinary.canvas.GameStatisticsFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GameStatisticsFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stringBuffer { _stringBuffer }
  stringBuffer=(value) { _stringBuffer = value }

  initZeroes_GameStatisticsFactory() {
    _stringBuffer = null
  }
  initFields_GameStatisticsFactory() {
        _stringBuffer = StringMaker.new()
  }

  construct new() {
    initZeroes_GameStatisticsFactory()
    super()
    initFields_GameStatisticsFactory()
  }
    

    static getInstance() {
        return GameStatisticsFactory.instance
    }
    

    add(string) {
        if ((JR.length(_stringBuffer) > 12000)) {
            _stringBuffer.delete(0, JR.length(_stringBuffer))
            _stringBuffer.append("Old Stats Cleared")
        }
        _stringBuffer.append(string)
    }
    

    toString() {
        return JR.objectString(StringMaker.new().append(super.toString()).append(JR.objectString(_stringBuffer)))
    }
}

import "../../../org/allbinary/logic/string/StringMaker" for StringMaker

