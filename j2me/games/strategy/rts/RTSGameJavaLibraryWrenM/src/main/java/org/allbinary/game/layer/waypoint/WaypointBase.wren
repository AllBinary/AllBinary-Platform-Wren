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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class WaypointBase is JObject {
    static NULL_WAYPOINT_BASE {
    if (__NULL_WAYPOINT_BASE_set == null) {
      __NULL_WAYPOINT_BASE_set = true
      __NULL_WAYPOINT_BASE = WaypointBase.new(NoSound.getInstance())
    }
    return __NULL_WAYPOINT_BASE
  }
  static NULL_WAYPOINT_BASE=(value) {
    __NULL_WAYPOINT_BASE_set = true
    __NULL_WAYPOINT_BASE = value
  }
  connectedWaypointList { _connectedWaypointList }
  connectedWaypointList=(value) { _connectedWaypointList = value }
  sound { _sound }
  sound=(value) { _sound = value }
  allBinaryGameLayerManagerP { _allBinaryGameLayerManagerP }
  allBinaryGameLayerManagerP=(value) { _allBinaryGameLayerManagerP = value }

  initFields_WaypointBase() {
    _connectedWaypointList = null
    _sound = null
    _allBinaryGameLayerManagerP = null
        _connectedWaypointList = BasicArrayListD.new()
        
        _allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
  }
    

    construct new(sound) {
    super()
    initFields_WaypointBase()
        _sound = sound
    }
    

    getSound() {
        return _sound
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        _allBinaryGameLayerManagerP = allBinaryGameLayerManager
    }
    

    getConnectedWaypointList() {
        return _connectedWaypointList
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    getPathFindingInfo(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPathsList(geographicMapCellPosition, pathFindingInfo, multipassState) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPathsListRunnable(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPathsListFromCacheOnly(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    visit(unitLayer) {
    }
    

    reset() {
    }
    

    getType() {
        return 0
    }
}

import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/audio/NoSound" for NoSound
import "../../../../../org/allbinary/media/audio/Sound" for Sound
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/MultipassState" for MultipassState
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

