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

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class BaseDropCellPositionGenerator is JObject {

  initFields_BaseDropCellPositionGenerator() {
  }

  construct new() {
    super()
    initFields_BaseDropCellPositionGenerator()
  }
    

    getName() {
        return JR.className(this)
    }
    

    update(allBinaryGameLayerManager, geographicMapInterface) {
    }
    

    isDropAllowedAt(geographicMapCellPosition) {
        return true
    }
    

    processTick(allBinaryLayerManager) {
    }
}

import "../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "./DropCellPositionGeneratorInterface" for DropCellPositionGeneratorInterface

