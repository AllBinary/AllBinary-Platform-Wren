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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeographicMapInterface is JObject {
    

    getId() {
        Fiber.abort(JR.exception("AbstractMethodError", "getId"))
    }
    

    getName() {
        Fiber.abort(JR.exception("AbstractMethodError", "getName"))
    }
    

    reset() {
        Fiber.abort(JR.exception("AbstractMethodError", "reset"))
    }
    

    getAllBinaryTiledLayer() {
        Fiber.abort(JR.exception("AbstractMethodError", "getAllBinaryTiledLayer"))
    }
    

    getCellPositionsAt(layer, currentCellPositionArray, cellPositionArray) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellPositionsAt"))
    }
    

    getCellPositionAtXY(x, y) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellPositionAtXY"))
    }
    

    getCellPositionAtXYNoThrow(x, y) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellPositionAtXYNoThrow"))
    }
    

    getCellTypeFromMapCellTypeInt(cellTypeId) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellTypeFromMapCellTypeInt"))
    }
    

    getCellTypeAtXY(x, y) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellTypeAtXY"))
    }
    

    getCellTypeAt(geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "getCellTypeAt"))
    }
    

    getGeographicMapCellPositionFactory() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGeographicMapCellPositionFactory"))
    }
    

    getGeographicMapCellPositionFactoryInterface() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGeographicMapCellPositionFactoryInterface"))
    }
    

    getForegroundBasicColor() {
        Fiber.abort(JR.exception("AbstractMethodError", "getForegroundBasicColor"))
    }
    

    getBackgroundBasicColor() {
        Fiber.abort(JR.exception("AbstractMethodError", "getBackgroundBasicColor"))
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../../java/lang/Integer" for Integer
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./GeographicMapCellType" for GeographicMapCellType
import "./BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "./GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface

