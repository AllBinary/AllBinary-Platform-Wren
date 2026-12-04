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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class WaypointBehaviorBase is JObject {
  ownedWaypointList { _ownedWaypointList }
  ownedWaypointList=(value) { _ownedWaypointList = value }
  waypointOverridesAttacking { _waypointOverridesAttacking }
  waypointOverridesAttacking=(value) { _waypointOverridesAttacking = value }
  waypoint { _waypoint }
  waypoint=(value) { _waypoint = value }
  steeringVisitorList { _steeringVisitorList }
  steeringVisitorList=(value) { _steeringVisitorList = value }

  initFields_WaypointBehaviorBase() {
    _ownedWaypointList = null
    _waypointOverridesAttacking = false
    _waypoint = null
    _steeringVisitorList = null
        
        _waypointOverridesAttacking = true
        _waypoint = WaypointBase.NULL_WAYPOINT_BASE
        _steeringVisitorList = BasicArrayListD.new()
  }
    

    construct new() {
    super()
    initFields_WaypointBehaviorBase()
        _ownedWaypointList = BasicArrayListS.new(1)
    }
    

    getName() {
        return JR.className(this)
    }
    

    isRunning() {
        return false
    }
    

    processTick(allBinaryLayerManager) {
    }
    

    getOwnedWaypointList() {
        return _ownedWaypointList
    }
    

    getWaypoint() {
        return _waypoint
    }
    

    setWaypoint(waypoint) {
        _waypoint = waypoint
    }
    

    getSteeringVisitorList() {
        return _steeringVisitorList
    }
    

    getMovementLogicAsString() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isInSensorRange(layerInterface, targetDistance) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentTargetLayerInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentTargetingStateString() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isTrackingWaypoint() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentPathGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentGeographicMapCellHistory() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isWaypointOverridesAttacking() {
        return _waypointOverridesAttacking
    }
    

    getNextUnvisitedPathGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    needToMove() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setWaypointPathsList(waypointPathsList) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWaypointPathsList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setTarget(layerInterface) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setTargetWithDistance(layerInterface, anotherTargetDistance) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    clearTarget() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    updatePathOnTargetMove(reason) {
    }
}

import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/game/layer/waypoint/WaypointBase" for WaypointBase
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/game/tick/TickableInterface" for TickableInterface
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "./PathFindingLayerInterface" for PathFindingLayerInterface

