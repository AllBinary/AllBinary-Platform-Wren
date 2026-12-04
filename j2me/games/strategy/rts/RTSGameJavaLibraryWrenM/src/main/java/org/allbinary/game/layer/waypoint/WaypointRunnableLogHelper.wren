/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR

class WaypointRunnableLogHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = WaypointRunnableLogHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_WaypointRunnableLogHelper() {
  }

  construct new() {
    super()
    initFields_WaypointRunnableLogHelper()
  }
    

    static getInstance() {
        return WaypointRunnableLogHelper.instance
    }
    

    start(pathFindingLayerInterface) {
    }
    

    end(pathFindingLayerInterface) {
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface

