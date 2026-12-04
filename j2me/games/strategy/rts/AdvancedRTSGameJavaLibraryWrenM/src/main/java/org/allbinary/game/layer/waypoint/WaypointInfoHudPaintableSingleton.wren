/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class WaypointInfoHudPaintableSingleton is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = WaypointInfoHudPaintable.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_WaypointInfoHudPaintableSingleton() {
  }

  construct new() {
    super()
    initFields_WaypointInfoHudPaintableSingleton()
  }
    

    static getInstance() {
        return WaypointInfoHudPaintableSingleton.instance
    }
}

import "./WaypointInfoHudPaintable" for WaypointInfoHudPaintable

