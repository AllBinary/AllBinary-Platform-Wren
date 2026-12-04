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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class MultiGeographicMapBehavior is JObject {

  initFields_MultiGeographicMapBehavior() {
  }

  construct new() {
    super()
    initFields_MultiGeographicMapBehavior()
  }
    

    getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        var size = geographicMapInterfaceArray.count
        var cellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            cellType = geographicMapInterfaceArray[index].getCellTypeAt(geographicMapCellPosition)
            geographicMapCellTypeArray[index] = cellType
            }
        }
        return geographicMapCellTypeArray
    }
}

import "./GeographicMapCellType" for GeographicMapCellType
import "./BasicGeographicMap" for BasicGeographicMap
import "./GeographicMapCellPosition" for GeographicMapCellPosition

