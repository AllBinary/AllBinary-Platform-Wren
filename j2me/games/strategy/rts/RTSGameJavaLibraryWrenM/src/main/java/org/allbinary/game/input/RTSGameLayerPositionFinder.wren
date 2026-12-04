/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR

class RTSGameLayerPositionFinder is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSGameLayerPositionFinder.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_RTSGameLayerPositionFinder() {
  }
    

    static getInstance() {
        return RTSGameLayerPositionFinder.instance
    }
    

    construct new() {
    super()
    initFields_RTSGameLayerPositionFinder()
    }
    

    getLayerInterface(geographicMapCellPosition) {
        return DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
    }
}

import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "./LayerPositionFinderInterface" for LayerPositionFinderInterface

