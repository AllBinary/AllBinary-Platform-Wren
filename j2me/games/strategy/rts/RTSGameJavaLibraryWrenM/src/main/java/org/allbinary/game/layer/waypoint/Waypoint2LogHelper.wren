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

import "../../../../../allbinary_java" for JObject, JException, JR

class Waypoint2LogHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = Waypoint2LogHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_Waypoint2LogHelper() {
  }

  construct new() {
    super()
    initFields_Waypoint2LogHelper()
  }
    

    static getInstance() {
        return Waypoint2LogHelper.instance
    }
    

    initRange(associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
    }
    

    processPossibleTarget(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
    }
    

    processSetTarget(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    processPossibleTargetCloser(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    setTarget(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    setTargetPath(associatedAdvancedRTSGameLayer) {
    }
    

    setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
    }
    

    processWaypoint(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size) {
    }
    

    processWaypointTracked(associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
    }
    

    processWaypointTrackedVisit(associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
    }
    

    processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer, reason) {
    }
    

    wander(associatedAdvancedRTSGameLayer) {
    }
    

    targetDestroyed(associatedAdvancedRTSGameLayer) {
    }
    

    processTargeting(associatedAdvancedRTSGameLayer, dx, dy) {
    }
    

    processTargetingNonWayPoint(associatedAdvancedRTSGameLayer, dx, dy) {
    }
    

    removeWaypoint(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
    }
    

    removeWaypointList(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
    }
    

    removeWaypointClear(associatedAdvancedRTSGameLayer) {
    }
    

    clearTarget(associatedAdvancedRTSGameLayer) {
    }
    

    addWaypointFromUser(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    targetMovedSoRetarget(associatedAdvancedRTSGameLayer) {
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

