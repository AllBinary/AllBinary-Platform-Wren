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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR

class PathData is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PathData.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  OFFSET { _OFFSET }
  OFFSET=(value) { _OFFSET = value }

  initFields_PathData() {
    _OFFSET = 0
        _OFFSET = 400
  }

  construct new() {
    super()
    initFields_PathData()
  }
    

    static getInstance() {
        return PathData.instance
    }
}


