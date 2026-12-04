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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR

class NullRTSGameLayerPositionFinder is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullRTSGameLayerPositionFinder.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_NullRTSGameLayerPositionFinder() {
  }
    

    static getInstance() {
        return NullRTSGameLayerPositionFinder.instance
    }
    

    construct new() {
    super()
    initFields_NullRTSGameLayerPositionFinder()
    }
    

    getLayerInterface(geographicMapCellPosition) {
        var layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        return layerInterface
    }
}

import "../../../../../org/allbinary/game/input/LayerPositionFinderInterface" for LayerPositionFinderInterface
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory

