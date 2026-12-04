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

class TopViewCharacterInterface is JObject {
    

    terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y) {
        Fiber.abort(JR.exception("AbstractMethodError", "terrainMove"))
    }
    

    terrainEvent(x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "terrainEvent"))
    }
    

    move() {
        Fiber.abort(JR.exception("AbstractMethodError", "move"))
    }
    

    upp() {
        Fiber.abort(JR.exception("AbstractMethodError", "upp"))
    }
    

    leftp() {
        Fiber.abort(JR.exception("AbstractMethodError", "leftp"))
    }
    

    rightp() {
        Fiber.abort(JR.exception("AbstractMethodError", "rightp"))
    }
    

    reset() {
        Fiber.abort(JR.exception("AbstractMethodError", "reset"))
    }
}

import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType

