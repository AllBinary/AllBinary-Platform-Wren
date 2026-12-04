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
// package org.allbinary.media.graphics.geography.map.drop

import "../../../../../../../allbinary_java" for JObject, JException, JR
import "./BaseDropCellPositionGenerator" for BaseDropCellPositionGenerator

class NullDropCellPositionGenerator is BaseDropCellPositionGenerator {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullDropCellPositionGenerator.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_NullDropCellPositionGenerator() {
  }

  construct new() {
    super()
    initFields_NullDropCellPositionGenerator()
  }
    

    static getInstance() {
        return NullDropCellPositionGenerator.instance
    }
}


