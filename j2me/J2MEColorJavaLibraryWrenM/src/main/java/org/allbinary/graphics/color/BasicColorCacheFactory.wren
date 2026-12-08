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

class BasicColorCacheFactory is JObject {
  javaClassName { "org.allbinary.graphics.color.BasicColorCacheFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicColorCacheFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }

  initZeroes_BasicColorCacheFactory() {
    _hashtable = null
  }
  initFields_BasicColorCacheFactory() {
        _hashtable = StdUtil.getInstance().createHashtable()
  }
    

    static getInstance() {
        return BasicColorCacheFactory.instance
    }
    
    construct new() {
    initZeroes_BasicColorCacheFactory()
        super()
        initFields_BasicColorCacheFactory()
    }
    

    add(basicDefaultColor) {
        _hashtable.put(JR.intValue(basicDefaultColor), basicDefaultColor)
    }
    

    getAndOrCreate(integer) {
        var basicColor = _hashtable.get(integer)
        if ((basicColor == null)) {
            basicColor = BasicColorFactory.getInstance().createInstance(JR.intValue(integer))
            _hashtable.put(integer, basicColor)
        }
        return basicColor
    }
}

import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "./BasicColorFactory" for BasicColorFactory

