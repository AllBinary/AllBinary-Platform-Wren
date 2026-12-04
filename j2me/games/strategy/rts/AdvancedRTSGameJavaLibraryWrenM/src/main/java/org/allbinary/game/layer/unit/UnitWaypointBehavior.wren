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
// package org.allbinary.game.layer.unit

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase

class UnitWaypointBehavior is WaypointBehaviorBase {
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  unitWaypointStrings { _unitWaypointStrings }
  unitWaypointStrings=(value) { _unitWaypointStrings = value }
  longWeaponRange { _longWeaponRange }
  longWeaponRange=(value) { _longWeaponRange = value }
  sensorAction { _sensorAction }
  sensorAction=(value) { _sensorAction = value }
  completeTimeDelayHelper { _completeTimeDelayHelper }
  completeTimeDelayHelper=(value) { _completeTimeDelayHelper = value }
  currentGeographicMapCellHistoryP { _currentGeographicMapCellHistoryP }
  currentGeographicMapCellHistoryP=(value) { _currentGeographicMapCellHistoryP = value }
  lastPathGeographicMapCellPosition { _lastPathGeographicMapCellPosition }
  lastPathGeographicMapCellPosition=(value) { _lastPathGeographicMapCellPosition = value }
  currentPathGeographicMapCellPosition { _currentPathGeographicMapCellPosition }
  currentPathGeographicMapCellPosition=(value) { _currentPathGeographicMapCellPosition = value }
  FAKE_WAYPOINT_LAYER { _FAKE_WAYPOINT_LAYER }
  FAKE_WAYPOINT_LAYER=(value) { _FAKE_WAYPOINT_LAYER = value }
  targetList { _targetList }
  targetList=(value) { _targetList = value }
  possibleTargetList { _possibleTargetList }
  possibleTargetList=(value) { _possibleTargetList = value }
  associatedAdvancedRTSGameLayer { _associatedAdvancedRTSGameLayer }
  associatedAdvancedRTSGameLayer=(value) { _associatedAdvancedRTSGameLayer = value }
  moving { _moving }
  moving=(value) { _moving = value }
  movingFromStopped { _movingFromStopped }
  movingFromStopped=(value) { _movingFromStopped = value }
  waypointPathsListP { _waypointPathsListP }
  waypointPathsListP=(value) { _waypointPathsListP = value }
  currentTargetDistance { _currentTargetDistance }
  currentTargetDistance=(value) { _currentTargetDistance = value }
  currentTargetLayerInterfaceP { _currentTargetLayerInterfaceP }
  currentTargetLayerInterfaceP=(value) { _currentTargetLayerInterfaceP = value }
  trackingWaypoint { _trackingWaypoint }
  trackingWaypoint=(value) { _trackingWaypoint = value }
  repeatedToLong { _repeatedToLong }
  repeatedToLong=(value) { _repeatedToLong = value }

  initFields_UnitWaypointBehavior() {
    _commonSeps = null
    _unitWaypointStrings = null
    _longWeaponRange = 0
    _sensorAction = null
    _completeTimeDelayHelper = null
    _currentGeographicMapCellHistoryP = null
    _lastPathGeographicMapCellPosition = null
    _currentPathGeographicMapCellPosition = null
    _FAKE_WAYPOINT_LAYER = null
    _targetList = null
    _possibleTargetList = null
    _associatedAdvancedRTSGameLayer = null
    _moving = false
    _movingFromStopped = false
    _waypointPathsListP = null
    _currentTargetDistance = 0
    _currentTargetLayerInterfaceP = null
    _trackingWaypoint = false
    _repeatedToLong = null
        _commonSeps = CommonSeps.getInstance()
        _unitWaypointStrings = UnitWaypointStrings.getInstance()
        _longWeaponRange = 0
        _sensorAction = SensorActionFactory.getInstance().ATTACK
        
        
        _lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        
        
        
        
        _moving = false
        _movingFromStopped = false
        _waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance()
        _currentTargetDistance = Integer.MAX_VALUE
        _currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
        _trackingWaypoint = false
        _repeatedToLong = TimeDelayHelper.new(22000)
  }
    

    construct new(associatedAdvancedRTSGameLayer, fakeWaypoint) {
    super()
    initFields_UnitWaypointBehavior()
        _associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        _completeTimeDelayHelper = TimeDelayHelper.new(30000)
        _targetList = BasicArrayListD.new()
        _possibleTargetList = BasicArrayListD.new()
        this.setWaypointPathsList(BasicArrayListUtil.getInstance().getImmutableInstance())
        _currentGeographicMapCellHistoryP = GeographicMapCellHistory.new()
        _FAKE_WAYPOINT_LAYER = fakeWaypoint
    }
    

    initRange(weaponRange) {
        _longWeaponRange = JR.idiv(weaponRange, 2)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onWaypointEvent(event) {
        var advancedRTSGameLayer = event.getRtsLayer()
        _associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if (_associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer)
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer)
        }
    }
    

    addWaypointFromUser(advancedRTSGameLayer) {
    }
    

    addWaypointFromBuilding(advancedRTSGameLayer) {
        if (((advancedRTSGameLayer == PrimaryWaypointHelper.getInstance().getWaypointLayer()) || (advancedRTSGameLayer.getParentLayer() == _associatedAdvancedRTSGameLayer.getParentLayer()))) {
            if (!_targetList.contains(advancedRTSGameLayer)) {
                _associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if (advancedRTSGameLayer.isDestroyed()) {
                    Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(advancedRTSGameLayer)))
                }
                _targetList.add(advancedRTSGameLayer)
                _associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer, _targetList)
            }
        }
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        return false
    }
    

    insertWaypoint(index, rtsLayer) {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            _associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(_associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName())
            if (rtsLayer.isDestroyed()) {
                Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(rtsLayer)))
            }
            _targetList.addAt(index, rtsLayer)
            _associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(_associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), _targetList)
            return true
        }
        return false
    }
    

    move() {
        if (this.isMoving()) {
            this.setMovingFromStopped(false)
        } else {
            this.setMovingFromStopped(true)
        }
        this.setMoving(false)
    }
    

    setRandomGeographicMapCellHistory(pathsList) {
        var size = pathsList.size()
        _associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(_associatedAdvancedRTSGameLayer, pathsList)
        if ((size > 0)) {
            var geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance().getRandom(pathsList)
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        }
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList) {
        _lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if (_associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            _associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
        }
        _currentGeographicMapCellHistoryP.init()
        _associatedAdvancedRTSGameLayer.init(_currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint(true)
        this.getCompleteTimeDelayHelper().setStartTimeTNT()
    }
    

    canInsertWaypoint(index, rtsLayer) {
        if ((_targetList.size() > 4)) {
        } else if (_targetList.contains(rtsLayer)) {
        } else {
            return true
        }
        return false
    }
    

    addBuildingChase(allbinaryLayer, cellPosition) {
    }
    

    moveAwayFromBuilding(buildingLayer) {
        var geographicMapCellPosition = _associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        var list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, _FAKE_WAYPOINT_LAYER)) {
                _associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(_associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface(_FAKE_WAYPOINT_LAYER)
                var pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                _associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
            }
        }
    }
    

    needToMove() {
        _associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(_associatedAdvancedRTSGameLayer, this)
        if (((this.isTrackingWaypoint() || (_sensorAction == SensorActionFactory.getInstance().EVADE)) || (((_currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getCurrentTargetDistance() >= (_longWeaponRange + _currentTargetLayerInterfaceP.getHalfHeight())))))) {
            _repeatedToLong.setStartTimeTNT()
            return true
        }
        if (_repeatedToLong.isTimeTNT()) {
            var message = "Repeating too long: " + JR.str(this.getMovementLogicAsString())
            ForcedLogUtil.log(message, _associatedAdvancedRTSGameLayer)
        }
        return false
    }
    

    getMovementLogicAsString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(this.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(_sensorAction.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(_currentTargetLayerInterfaceP))
        if ((_currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(this.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(JR.i32((_longWeaponRange + _currentTargetLayerInterfaceP.getHalfHeight())))
        }
        return stringBuffer.toString()
    }
    

    isMovingFromStopped() {
        return _movingFromStopped
    }
    

    setMovingFromStopped(movingFromStopped) {
        _movingFromStopped = movingFromStopped
    }
    

    setWaypointPathsList(waypointPathsList) {
        _waypointPathsListP = waypointPathsList
    }
    

    getWaypointPathsList() {
        return _waypointPathsListP
    }
    

    isMoving() {
        return _moving
    }
    

    setMoving(moving) {
        _moving = moving
    }
    

    isTrackingWaypoint() {
        return _trackingWaypoint
    }
    

    getPossibleTargetList() {
        return _possibleTargetList
    }
    

    setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition) {
        _lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
    }
    

    getLastPathGeographicMapCellPosition() {
        return _lastPathGeographicMapCellPosition
    }
    

    setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition) {
        _currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
    }
    

    getCurrentPathGeographicMapCellPosition() {
        return _currentPathGeographicMapCellPosition
    }
    

    setSensorAction(sensorAction) {
        _sensorAction = sensorAction
    }
    

    getSensorAction() {
        return _sensorAction
    }
    

    setCurrentTargetLayerInterface(currentTargetLayerInterface) {
        _currentTargetLayerInterfaceP = currentTargetLayerInterface
    }
    

    getCurrentTargetLayerInterface() {
        return _currentTargetLayerInterfaceP
    }
    

    setCurrentTargetDistance(currentTargetDistance) {
        _currentTargetDistance = currentTargetDistance
    }
    

    getCurrentTargetDistance() {
        return _currentTargetDistance
    }
    

    getCompleteTimeDelayHelper() {
        return _completeTimeDelayHelper
    }
    

    getCurrentGeographicMapCellHistory() {
        return _currentGeographicMapCellHistoryP
    }
    

    setTrackingWaypoint(trackingWaypoint) {
        _trackingWaypoint = trackingWaypoint
    }
}

import "../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper" for PrimaryWaypointHelper
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/SensorAction" for SensorAction
import "../../../../../org/allbinary/game/layer/SensorActionFactory" for SensorActionFactory
import "../../../../../org/allbinary/game/layer/building/BuildingLayer" for BuildingLayer
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface" for WaypointEventListenerInterface
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../java/lang/Integer" for Integer
import "./UnitWaypointStrings" for UnitWaypointStrings
import "./UnitLayer" for UnitLayer

