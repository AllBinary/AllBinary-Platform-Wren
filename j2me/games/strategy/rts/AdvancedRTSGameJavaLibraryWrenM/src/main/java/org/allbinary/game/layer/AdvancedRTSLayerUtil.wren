/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class AdvancedRTSLayerUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = AdvancedRTSLayerUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_AdvancedRTSLayerUtil() {
  }

  construct new() {
    super()
    initFields_AdvancedRTSLayerUtil()
  }
    

    static getInstance() {
        return AdvancedRTSLayerUtil.instance
    }
    

    createFakeRTSLayerHashtable(baseRaceTrackGeographicMap) {
        var hashtable = RTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap)
        hashtable.put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance().getAt(50))
        return hashtable
    }
}

import "../../../../org/allbinary/game/layer/waypoint/WorkWaypoint" for WorkWaypoint
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap" for BaseRaceTrackGeographicMap
import "../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "./RTSLayerUtil" for RTSLayerUtil

