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
// package org.allbinary.game.view

import "../../../../allbinary_java" for JObject, JException, JR

class TileLayerPositionIntoViewPositionUtil is JObject {

  initFields_TileLayerPositionIntoViewPositionUtil() {
  }

  construct new() {
    super()
    initFields_TileLayerPositionIntoViewPositionUtil()
  }
    

    static init(gameCanvasInterface, viewPosition) {
        var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager()
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        viewPosition.setTiledLayer(tiledLayer)
    }
}

import "../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface

