/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.platform

import "../../allbinary_java" for JObject, JException, JR

class ThreedObjResources is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ThreedObjResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }

  initFields_ThreedObjResources() {
    _hashtable = null
        _hashtable = StdUtil.getInstance().createHashtable()
  }

  construct new() {
    super()
    initFields_ThreedObjResources()
  }
    

    static getInstance() {
        return ThreedObjResources.instance
    }
    

    get(resourceName) {
        var resourceName2 = _hashtable.get(resourceName)
        if ((resourceName2 != null)) {
            return resourceName2
        }
        return resourceName
    }
}

import "../../org/allbinary/logic/StdUtil" for StdUtil
import "../../org/allbinary/util/ABHashtable" for ABHashtable

