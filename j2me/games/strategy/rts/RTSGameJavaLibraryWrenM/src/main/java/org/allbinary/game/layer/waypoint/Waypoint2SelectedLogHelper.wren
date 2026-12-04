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
import "./Waypoint2LogHelper" for Waypoint2LogHelper

class Waypoint2SelectedLogHelper is Waypoint2LogHelper {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = Waypoint2SelectedLogHelper.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  positionStrings { _positionStrings }
  positionStrings=(value) { _positionStrings = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  ENEMY_POSSIBLE_TARGET { _ENEMY_POSSIBLE_TARGET }
  ENEMY_POSSIBLE_TARGET=(value) { _ENEMY_POSSIBLE_TARGET = value }
  CLOSE_RANGE { _CLOSE_RANGE }
  CLOSE_RANGE=(value) { _CLOSE_RANGE = value }
  SENSOR_RANGE { _SENSOR_RANGE }
  SENSOR_RANGE=(value) { _SENSOR_RANGE = value }
  ONLY_TARGETS { _ONLY_TARGETS }
  ONLY_TARGETS=(value) { _ONLY_TARGETS = value }
  SHORTER_THAN_CURRENT_TARGET_DISTANCE { _SHORTER_THAN_CURRENT_TARGET_DISTANCE }
  SHORTER_THAN_CURRENT_TARGET_DISTANCE=(value) { _SHORTER_THAN_CURRENT_TARGET_DISTANCE = value }
  CURRENT_TARGET_DESTROYED { _CURRENT_TARGET_DESTROYED }
  CURRENT_TARGET_DESTROYED=(value) { _CURRENT_TARGET_DESTROYED = value }
  CURRENT_TARGET_NOT_AVAILABLE { _CURRENT_TARGET_NOT_AVAILABLE }
  CURRENT_TARGET_NOT_AVAILABLE=(value) { _CURRENT_TARGET_NOT_AVAILABLE = value }
  PROCESS_POSSIBLE_TARGET { _PROCESS_POSSIBLE_TARGET }
  PROCESS_POSSIBLE_TARGET=(value) { _PROCESS_POSSIBLE_TARGET = value }

  initFields_Waypoint2SelectedLogHelper() {
    _logUtil = null
    _commonSeps = null
    _positionStrings = null
    _stringUtil = null
    _ENEMY_POSSIBLE_TARGET = null
    _CLOSE_RANGE = null
    _SENSOR_RANGE = null
    _ONLY_TARGETS = null
    _SHORTER_THAN_CURRENT_TARGET_DISTANCE = null
    _CURRENT_TARGET_DESTROYED = null
    _CURRENT_TARGET_NOT_AVAILABLE = null
    _PROCESS_POSSIBLE_TARGET = null
        _logUtil = LogUtil.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _positionStrings = PositionStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: "
        _CLOSE_RANGE = "closeRange: "
        _SENSOR_RANGE = " sensorRange: "
        _ONLY_TARGETS = " Only Targets: "
        _SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: "
        _CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: "
        _CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: "
        _PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1"
  }

  construct new() {
    super()
    initFields_Waypoint2SelectedLogHelper()
  }
    

    static getInstance() {
        return Waypoint2SelectedLogHelper.instanceC
    }
    

    initRange(associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_CLOSE_RANGE)
        stringBuffer.appendint(closeRange)
        stringBuffer.append(_SENSOR_RANGE)
        stringBuffer.appendint(sensorRange)
        _logUtil.putF(stringBuffer.toString(), this, "selected: initRange")
    }
    

    processPossibleTarget(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
        if ((waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(layerInterface, anotherTargetDistance))) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
            stringBuffer.append(_ONLY_TARGETS)
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets())
            stringBuffer.append(_SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance)
            stringBuffer.append(_CURRENT_TARGET_DESTROYED)
            stringBuffer.appendboolean(isCurrentTargetDestroyed)
            stringBuffer.append(_CURRENT_TARGET_NOT_AVAILABLE)
            stringBuffer.appendboolean(((waypointBehaviorBase.getCurrentTargetLayerInterface() == null)))
            _logUtil.putF(stringBuffer.toString(), this, _PROCESS_POSSIBLE_TARGET)
        }
    }
    

    processSetTarget(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        stringBuffer.append(_ENEMY_POSSIBLE_TARGET)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        _logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget2")
    }
    

    processPossibleTargetCloser(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        stringBuffer.append(_ENEMY_POSSIBLE_TARGET)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        _logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget3")
    }
    

    setTarget(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getName())
        stringBuffer.append(" targeting: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" at: ")
        stringBuffer.appendint(anotherTargetDistance)
        stringBuffer.append(" instead of: ")
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        _logUtil.putF(stringBuffer.toString(), this, "selected: setTarget")
    }
    

    setTargetPath(associatedAdvancedRTSGameLayer) {
        _logUtil.putF("Target Destroyed", this, "selected: setTargetPath")
    }
    

    setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Set Path To Target: ")
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetLayerInterface().getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()))
        _logUtil.putF(stringBuffer.toString(), this, "selected: setTargetPath")
    }
    

    processWaypoint(associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Size: ")
        stringBuffer.appendint(size)
        stringBuffer.append(" Waypoint: ")
        stringBuffer.append(targetLayer.getName())
        stringBuffer.append(" Target: ")
        stringBuffer.append(_stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()))
        stringBuffer.append(" isTrackingWaypoint: ")
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint())
        stringBuffer.append(" WaypointOverridesAttacking: ")
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking())
        _logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")
    }
    

    processWaypointTracked(associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" currentPathGeographicMapCellPosition: ")
        stringBuffer.append(_stringUtil.toString(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()))
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ")
        stringBuffer.append(_stringUtil.toString(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()))
        stringBuffer.append(" Tracked: ")
        stringBuffer.append(_stringUtil.toString(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()))
        _logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")
    }
    

    processWaypointTrackedVisit(associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Visited: ")
        stringBuffer.append(_stringUtil.toString(geographicMapCellPosition))
        _logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")
    }
    

    processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer, reason) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, "turnTo")
    }
    

    wander(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander")
    }
    

    targetDestroyed(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed").toString(), this, "selected: processTargeting")
    }
    

    processTargeting(associatedAdvancedRTSGameLayer, dx, dy) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        _logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting")
    }
    

    processTargetingNonWayPoint(associatedAdvancedRTSGameLayer, dx, dy) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Targeting Non Waypoint ")
        stringBuffer.append(_positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        _logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting")
    }
    

    removeWaypoint(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" remove: ")
        stringBuffer.append(waypointLayer.getName())
        stringBuffer.append(" because: ")
        stringBuffer.append(reason)
        _logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint")
    }
    

    removeWaypointList(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(_stringUtil.toString(list))
        _logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint")
    }
    

    removeWaypointClear(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint").toString(), this, "selected: removeWaypoint")
    }
    

    clearTarget(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target").toString(), this, "selected: clearTarget")
    }
    

    addWaypointFromUser(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint to Selected: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if ((advancedRTSGameLayer.getParentLayer() != null)) {
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        }
        _logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")
    }
    

    targetMovedSoRetarget(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting").toString(), this, "turnTo")
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

