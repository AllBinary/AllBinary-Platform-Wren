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

import "../../../../allbinary_java" for JObject, JException, JR

class RTSLayerLogHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSLayerLogHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_RTSLayerLogHelper() {
  }

  construct new() {
    super()
    initFields_RTSLayerLogHelper()
  }
    

    static getInstance() {
        return RTSLayerLogHelper.instance
    }
    

    setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer, pathsList) {
    }
    

    trackTo(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
    }
    

    turnTo(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
    }
    

    doneMoving(associatedAdvancedRTSGameLayer) {
    }
    

    closeEnough(associatedAdvancedRTSGameLayer) {
    }
    

    movingLeft(associatedAdvancedRTSGameLayer) {
    }
    

    movingRight(associatedAdvancedRTSGameLayer) {
    }
    

    movingUp(associatedAdvancedRTSGameLayer) {
    }
    

    movingDown(associatedAdvancedRTSGameLayer) {
    }
    

    currentMoveEnded(associatedAdvancedRTSGameLayer) {
    }
    

    evade(associatedAdvancedRTSGameLayer) {
    }
    

    rotateLeft(associatedAdvancedRTSGameLayer) {
    }
    

    rotateRight(associatedAdvancedRTSGameLayer) {
    }
    

    handle(associatedAdvancedRTSGameLayer, movementAngle) {
    }
    

    noRotation(associatedAdvancedRTSGameLayer) {
    }
    

    notOnPath(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
    }
}

import "../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../org/allbinary/math/NamedAngle" for NamedAngle
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./PathFindingLayerInterface" for PathFindingLayerInterface

