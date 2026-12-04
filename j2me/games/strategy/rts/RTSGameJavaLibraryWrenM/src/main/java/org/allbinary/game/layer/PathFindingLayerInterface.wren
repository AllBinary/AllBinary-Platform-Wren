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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/layer/waypoint/WaypointLayerInterface" for WaypointLayerInterface

class PathFindingLayerInterface is JObject {
    

    getEndGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("AbstractMethodError", "getEndGeographicMapCellPositionList"))
    }
    

    shouldHandleStartSameAsEnd() {
        Fiber.abort(JR.exception("AbstractMethodError", "shouldHandleStartSameAsEnd"))
    }
    

    getGeographicMapCellPositionArea() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGeographicMapCellPositionArea"))
    }
    

    getHudPaintable() {
        Fiber.abort(JR.exception("AbstractMethodError", "getHudPaintable"))
    }
    

    handleCost(ownerLayer) {
        Fiber.abort(JR.exception("AbstractMethodError", "handleCost"))
    }
    

    getParentLayer() {
        Fiber.abort(JR.exception("AbstractMethodError", "getParentLayer"))
    }
    

    getRTSLayer2LogHelper() {
        Fiber.abort(JR.exception("AbstractMethodError", "getRTSLayer2LogHelper"))
    }
    

    setTarget(targetGameLayer) {
        Fiber.abort(JR.exception("AbstractMethodError", "setTarget"))
    }
}

import "../../../../org/allbinary/game/combat/destroy/DestroyableInterface" for DestroyableInterface
import "../../../../org/allbinary/game/identification/GroupInterfaceCompositeInterface" for GroupInterfaceCompositeInterface
import "../../../../org/allbinary/game/input/GameKeyEventSourceInterface" for GameKeyEventSourceInterface
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "./SelectionHudPaintable" for SelectionHudPaintable
import "./RTSLayer2LogHelper" for RTSLayer2LogHelper

