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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class WaypointLayerInterface is JObject {
    

    init(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        Fiber.abort(JR.exception("AbstractMethodError", "init"))
    }
    

    getMoveOutOfBuildAreaPath(geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "getMoveOutOfBuildAreaPath"))
    }
    

    setClosestGeographicMapCellHistory(pathsList) {
        Fiber.abort(JR.exception("AbstractMethodError", "setClosestGeographicMapCellHistory"))
    }
    

    teleportTo(geographicMapCellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "teleportTo"))
    }
    

    setLoad(resource) {
        Fiber.abort(JR.exception("AbstractMethodError", "setLoad"))
    }
    

    getSurroundingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("AbstractMethodError", "getSurroundingGeographicMapCellPositionList"))
    }
    

    isSelected() {
        Fiber.abort(JR.exception("AbstractMethodError", "isSelected"))
    }
    

    shouldAddWaypointFromBuilding() {
        Fiber.abort(JR.exception("AbstractMethodError", "shouldAddWaypointFromBuilding"))
    }
    

    isShowMoreCaptionStates() {
        Fiber.abort(JR.exception("AbstractMethodError", "isShowMoreCaptionStates"))
    }
    

    trackTo(reason) {
        Fiber.abort(JR.exception("AbstractMethodError", "trackTo"))
    }
    

    trackToDXY(dx, dy) {
        Fiber.abort(JR.exception("AbstractMethodError", "trackToDXY"))
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        Fiber.abort(JR.exception("AbstractMethodError", "buildingChase"))
    }
    

    getTrackingEvent() {
        Fiber.abort(JR.exception("AbstractMethodError", "getTrackingEvent"))
    }
    

    allStop() {
        Fiber.abort(JR.exception("AbstractMethodError", "allStop"))
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        Fiber.abort(JR.exception("AbstractMethodError", "isWaypointListEmptyOrOnlyTargets"))
    }
    

    getCurrentGeographicMapCellPosition() {
        Fiber.abort(JR.exception("AbstractMethodError", "getCurrentGeographicMapCellPosition"))
    }
    

    getTopLeftGeographicMapCellPosition() {
        Fiber.abort(JR.exception("AbstractMethodError", "getTopLeftGeographicMapCellPosition"))
    }
    

    getCaptionAnimationHelper() {
        Fiber.abort(JR.exception("AbstractMethodError", "getCaptionAnimationHelper"))
    }
    

    getWaypointBehavior() {
        Fiber.abort(JR.exception("AbstractMethodError", "getWaypointBehavior"))
    }
    

    getWaypointLogHelper() {
        Fiber.abort(JR.exception("AbstractMethodError", "getWaypointLogHelper"))
    }
    

    getWaypoint2LogHelper() {
        Fiber.abort(JR.exception("AbstractMethodError", "getWaypoint2LogHelper"))
    }
    

    getWaypointRunnableLogHelper() {
        Fiber.abort(JR.exception("AbstractMethodError", "getWaypointRunnableLogHelper"))
    }
}

import "../../../../../org/allbinary/animation/caption/CaptionAnimationHelperBase" for CaptionAnimationHelperBase
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./WaypointLogHelper" for WaypointLogHelper
import "./Waypoint2LogHelper" for Waypoint2LogHelper
import "./WaypointRunnableLogHelper" for WaypointRunnableLogHelper

