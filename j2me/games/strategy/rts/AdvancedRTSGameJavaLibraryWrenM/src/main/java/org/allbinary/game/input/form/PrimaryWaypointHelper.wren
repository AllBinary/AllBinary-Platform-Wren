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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR

class PrimaryWaypointHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PrimaryWaypointHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  waypointLayer { _waypointLayer }
  waypointLayer=(value) { _waypointLayer = value }

  initFields_PrimaryWaypointHelper() {
    _waypointLayer = null
        _waypointLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  }
    

    static getInstance() {
        return PrimaryWaypointHelper.instance
    }
    

    construct new() {
    super()
    initFields_PrimaryWaypointHelper()
    }
    

    getWaypointLayer() {
        return _waypointLayer
    }
    

    setWaypointLayer(waypointLayer) {
        _waypointLayer = waypointLayer
    }
}

import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/waypoint/WaypointLayer" for WaypointLayer

