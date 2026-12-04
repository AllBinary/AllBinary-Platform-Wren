/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GeographicMapCellPositionAreaInterface is JObject {
    

    getNextSurroundingGeographicMapCellPosition() {
        Fiber.abort(JR.exception("AbstractMethodError", "getNextSurroundingGeographicMapCellPosition"))
    }
    

    getOccupyingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("AbstractMethodError", "getOccupyingGeographicMapCellPositionList"))
    }
    

    getSurroundingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("AbstractMethodError", "getSurroundingGeographicMapCellPositionList"))
    }
    

    update(geographicMapInterface) {
        Fiber.abort(JR.exception("AbstractMethodError", "update"))
    }
}

import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

