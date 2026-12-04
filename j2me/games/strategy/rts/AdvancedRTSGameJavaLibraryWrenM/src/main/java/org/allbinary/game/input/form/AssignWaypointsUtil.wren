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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class AssignWaypointsUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = AssignWaypointsUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  WAYPOINT_EVENT { _WAYPOINT_EVENT }
  WAYPOINT_EVENT=(value) { _WAYPOINT_EVENT = value }

  initFields_AssignWaypointsUtil() {
    _logUtil = null
    _WAYPOINT_EVENT = null
        _logUtil = LogUtil.getInstance()
        _WAYPOINT_EVENT = RTSLayerEvent.new(NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  }

  construct new() {
    super()
    initFields_AssignWaypointsUtil()
  }
    

    static getInstance() {
        return AssignWaypointsUtil.instance
    }
    

    set(unitLayer, ownerAdvancedRTSGameLayer) {
        var jerror0 = Fiber.new {
            var list = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList()
            var unitWaypointBehavior = unitLayer.getWaypointBehavior()
            if (true) {
                var index = JR.i32(list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var ownedWaypointLayer = list.get(index)
                _WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer)
                unitWaypointBehavior.onWaypointEvent(_WAYPOINT_EVENT)
                }
            }
            var waypointLayer = PrimaryWaypointHelper.getInstance().getWaypointLayer()
            if ((waypointLayer != NullPathFindingLayer.NULL_PATH_FINDING_LAYER)) {
                _WAYPOINT_EVENT.setRtsLayer(waypointLayer)
                unitWaypointBehavior.onWaypointEvent(_WAYPOINT_EVENT)
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "set", e)
        }
    }
}

import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/unit/UnitLayer" for UnitLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointBehavior" for UnitWaypointBehavior
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./PrimaryWaypointHelper" for PrimaryWaypointHelper

