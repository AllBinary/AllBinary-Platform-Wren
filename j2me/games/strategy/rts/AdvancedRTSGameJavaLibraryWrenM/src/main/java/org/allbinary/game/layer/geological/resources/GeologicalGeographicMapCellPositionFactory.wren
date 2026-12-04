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
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeologicalGeographicMapCellPositionFactory is JObject {
  resourcePerMapCellType { _resourcePerMapCellType }
  resourcePerMapCellType=(value) { _resourcePerMapCellType = value }

  initFields_GeologicalGeographicMapCellPositionFactory() {
    _resourcePerMapCellType = null
        
  }
    

    construct new(resourcePerMapCellType) {
    super()
    initFields_GeologicalGeographicMapCellPositionFactory()
        _resourcePerMapCellType = resourcePerMapCellType
    }
    

    getInstance(geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var resources = (_resourcePerMapCellType[tiledLayer.getCell(i_column, i_row)] + MyRandomFactory.getInstance().getAbsoluteNextInt(1000))
        return GeologicalGeographicMapCellPosition.new(i_column, i_row, columns, rows, width, height, GeologicalResource.new(resources))
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "./GeologicalGeographicMapCellPosition" for GeologicalGeographicMapCellPosition
import "./GeologicalResource" for GeologicalResource

