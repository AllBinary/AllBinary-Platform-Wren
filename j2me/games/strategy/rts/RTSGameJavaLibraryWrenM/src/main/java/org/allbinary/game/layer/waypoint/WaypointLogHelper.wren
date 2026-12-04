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

class WaypointLogHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = WaypointLogHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_WaypointLogHelper() {
  }

  construct new() {
    super()
    initFields_WaypointLogHelper()
  }
    

    static getInstance() {
        return WaypointLogHelper.instance
    }
    

    onWaypointEvent(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    addWaypointFromBuilding(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    addWaypointFromBuildingList(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
    }
    

    insertWaypoint(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
    }
    

    insertWaypointList(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
    }
    

    setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer, pathsList) {
    }
    

    moveAwayFromBuilding(associatedAdvancedRTSGameLayer) {
    }
    

    needToMove(associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
    }
    

    setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer) {
    }
    

    setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
    }
    

    setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

