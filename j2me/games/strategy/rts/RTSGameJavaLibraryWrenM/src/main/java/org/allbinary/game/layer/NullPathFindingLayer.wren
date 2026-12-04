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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class NullPathFindingLayer is JObject {
    static NULL_PATH_FINDING_LAYER {
    if (__NULL_PATH_FINDING_LAYER_set == null) {
      __NULL_PATH_FINDING_LAYER_set = true
      __NULL_PATH_FINDING_LAYER = NullPathFindingLayer.new()
    }
    return __NULL_PATH_FINDING_LAYER
  }
  static NULL_PATH_FINDING_LAYER=(value) {
    __NULL_PATH_FINDING_LAYER_set = true
    __NULL_PATH_FINDING_LAYER = value
  }

  initFields_NullPathFindingLayer() {
  }

  construct new() {
    super()
    initFields_NullPathFindingLayer()
  }
    

    getName() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getEndGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    shouldHandleStartSameAsEnd() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGeographicMapCellPositionArea() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getHudPaintable() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    handleCost(ownerLayer) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getParentLayer() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getRTSLayer2LogHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setTarget(targetGameLayer) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    init(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getMoveOutOfBuildAreaPath(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setClosestGeographicMapCellHistory(pathsList) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    teleportTo(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setLoad(resource) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getSurroundingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isSelected() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    shouldAddWaypointFromBuilding() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isShowMoreCaptionStates() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    trackTo(reason) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    trackToDXY(dx, dy) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getTrackingEvent() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    allStop() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getTopLeftGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCaptionAnimationHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWaypointBehavior() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWaypointLogHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWaypoint2LogHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWaypointRunnableLogHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGroupInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isDestroyed() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getSourceId() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../org/allbinary/animation/caption/CaptionAnimationHelperBase" for CaptionAnimationHelperBase
import "../../../../org/allbinary/game/identification/Group" for Group
import "../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper" for Waypoint2LogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper" for WaypointLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper" for WaypointRunnableLogHelper
import "../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./PathFindingLayerInterface" for PathFindingLayerInterface
import "./GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "./SelectionHudPaintable" for SelectionHudPaintable
import "./RTSLayer2LogHelper" for RTSLayer2LogHelper
import "./WaypointBehaviorBase" for WaypointBehaviorBase

