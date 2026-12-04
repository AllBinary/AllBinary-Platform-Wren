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
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./PathFindingNodeCostInfoFactoryBaseInterface" for PathFindingNodeCostInfoFactoryBaseInterface

class PathFindingNodeCostInfoFactoryInterface is JObject {
    

    getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        Fiber.abort(JR.exception("AbstractMethodError", "getInstance"))
    }
    

    getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "getInstance"))
    }
    

    getTotalCost(comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "getTotalCost"))
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "./PathFindingNodeCostInfo" for PathFindingNodeCostInfo

