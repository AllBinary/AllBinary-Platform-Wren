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

class AdvancedRTSGameLayerPositionFinder is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = AdvancedRTSGameLayerPositionFinder.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_AdvancedRTSGameLayerPositionFinder() {
  }
    

    static getInstance() {
        return AdvancedRTSGameLayerPositionFinder.instance
    }
    

    construct new() {
    super()
    initFields_AdvancedRTSGameLayerPositionFinder()
    }
    

    getLayerInterface(geographicMapCellPosition) {
        var layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        if ((layerInterface == AllBinaryLayer.NULL_ALLBINARY_LAYER)) {
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        }
        return layerInterface
    }
}

import "../../../../../org/allbinary/game/input/LayerPositionFinderInterface" for LayerPositionFinderInterface
import "../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory" for WaypointCellPositionHistory
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory

