/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class TopViewCharacterBehavior is JObject {

  initFields_TopViewCharacterBehavior() {
  }

  construct new() {
    super()
    initFields_TopViewCharacterBehavior()
  }
    

    terrainEvent(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
    }
    

    terrainMove(layer, geographicMapInterfaceArray, x, y) {
    }
    

    hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray) {
        var size = geographicMapInterfaceArray.count
        var basicTopViewGeographicMapCellTypeFactory = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index])) {
                return true
            }
            }
        }
        return false
    }
}

import "../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellTypeFactory" for BasicTopViewGeographicMapCellTypeFactory

