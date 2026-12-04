/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

class RTSGameStrings is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSGameStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  DRAG_TO_SPOT { _DRAG_TO_SPOT }
  DRAG_TO_SPOT=(value) { _DRAG_TO_SPOT = value }
  NOT_YOURS { _NOT_YOURS }
  NOT_YOURS=(value) { _NOT_YOURS = value }
  NEW_UNIT { _NEW_UNIT }
  NEW_UNIT=(value) { _NEW_UNIT = value }
  NEW_WAYPOINT { _NEW_WAYPOINT }
  NEW_WAYPOINT=(value) { _NEW_WAYPOINT = value }
  BUILDING { _BUILDING }
  BUILDING=(value) { _BUILDING = value }
  UPGRADE { _UPGRADE }
  UPGRADE=(value) { _UPGRADE = value }
  DOWNGRADE { _DOWNGRADE }
  DOWNGRADE=(value) { _DOWNGRADE = value }
  NO_MONEY { _NO_MONEY }
  NO_MONEY=(value) { _NO_MONEY = value }
  SPOT_TAKEN { _SPOT_TAKEN }
  SPOT_TAKEN=(value) { _SPOT_TAKEN = value }
  BUILDING_COLLISION { _BUILDING_COLLISION }
  BUILDING_COLLISION=(value) { _BUILDING_COLLISION = value }
  STRUCTURE_TO_CLOSE { _STRUCTURE_TO_CLOSE }
  STRUCTURE_TO_CLOSE=(value) { _STRUCTURE_TO_CLOSE = value }
  MAP_EDGE { _MAP_EDGE }
  MAP_EDGE=(value) { _MAP_EDGE = value }
  ROAD_COLLISION { _ROAD_COLLISION }
  ROAD_COLLISION=(value) { _ROAD_COLLISION = value }
  SELECT_BUILD_SPOT { _SELECT_BUILD_SPOT }
  SELECT_BUILD_SPOT=(value) { _SELECT_BUILD_SPOT = value }
  BUILD_ON_PATH { _BUILD_ON_PATH }
  BUILD_ON_PATH=(value) { _BUILD_ON_PATH = value }
  DRAGGABLE { _DRAGGABLE }
  DRAGGABLE=(value) { _DRAGGABLE = value }

  initFields_RTSGameStrings() {
    _DRAG_TO_SPOT = null
    _NOT_YOURS = null
    _NEW_UNIT = null
    _NEW_WAYPOINT = null
    _BUILDING = null
    _UPGRADE = null
    _DOWNGRADE = null
    _NO_MONEY = null
    _SPOT_TAKEN = null
    _BUILDING_COLLISION = null
    _STRUCTURE_TO_CLOSE = null
    _MAP_EDGE = null
    _ROAD_COLLISION = null
    _SELECT_BUILD_SPOT = null
    _BUILD_ON_PATH = null
    _DRAGGABLE = null
        _DRAG_TO_SPOT = "Please Drag"
        _NOT_YOURS = "Not Yours"
        _NEW_UNIT = "New Unit"
        _NEW_WAYPOINT = "New Waypoint"
        _BUILDING = "Building"
        _UPGRADE = "Upgrading"
        _DOWNGRADE = "Downgrading"
        _NO_MONEY = "Not Enough Money"
        _SPOT_TAKEN = "Spot Taken"
        _BUILDING_COLLISION = "Building Collision"
        _STRUCTURE_TO_CLOSE = "Building To Close"
        _MAP_EDGE = "Map Edge"
        _ROAD_COLLISION = "Road Collision"
        _SELECT_BUILD_SPOT = "Select Build Spot"
        _BUILD_ON_PATH = "Not On Path"
        _DRAGGABLE = "Draggable"
  }

  construct new() {
    super()
    initFields_RTSGameStrings()
  }
    

    static getInstance() {
        return RTSGameStrings.instance
    }
}


