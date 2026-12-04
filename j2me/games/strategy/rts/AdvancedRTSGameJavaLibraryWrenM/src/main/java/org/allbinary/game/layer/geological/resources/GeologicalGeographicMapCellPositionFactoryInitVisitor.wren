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
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeologicalGeographicMapCellPositionFactoryInitVisitor is JObject {

  initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor() {
  }

  construct new() {
    super()
    initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor()
  }
    

    visit(tiledLayer, cellPosition) {
        var geologicalGeographicMapCellPosition = (cellPosition)
        geologicalGeographicMapCellPosition.getGeologicalResource().init()
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface" for GeographicMapCellPositionFactoryInitVisitorInterface
import "./GeologicalGeographicMapCellPosition" for GeologicalGeographicMapCellPosition

