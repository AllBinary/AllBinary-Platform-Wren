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
import "./UnitWaypointBehavior" for UnitWaypointBehavior

class UnitWaypointBehavior2 is UnitWaypointBehavior {
    static runningWaypointPathList {
    if (__runningWaypointPathList_set == null) {
      __runningWaypointPathList_set = true
      __runningWaypointPathList = BasicArrayListD.new()
    }
    return __runningWaypointPathList
  }
  static runningWaypointPathList=(value) {
    __runningWaypointPathList_set = true
    __runningWaypointPathList = value
  }
    static TARGET_DISTANCE { "Target Distance" }
    static TARGET_LAYER { "Target Layer" }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  unitWaypointStrings { _unitWaypointStrings }
  unitWaypointStrings=(value) { _unitWaypointStrings = value }
  basicColorFactory { _basicColorFactory }
  basicColorFactory=(value) { _basicColorFactory = value }
  layerDistanceUtil { _layerDistanceUtil }
  layerDistanceUtil=(value) { _layerDistanceUtil = value }
  pathFindingThreadPool { _pathFindingThreadPool }
  pathFindingThreadPool=(value) { _pathFindingThreadPool = value }
  progressTimeDelayHelper { _progressTimeDelayHelper }
  progressTimeDelayHelper=(value) { _progressTimeDelayHelper = value }
  wanderPathsList { _wanderPathsList }
  wanderPathsList=(value) { _wanderPathsList = value }
  waypointPathRunnable { _waypointPathRunnable }
  waypointPathRunnable=(value) { _waypointPathRunnable = value }
  sensorRange { _sensorRange }
  sensorRange=(value) { _sensorRange = value }
  closeRange { _closeRange }
  closeRange=(value) { _closeRange = value }
  nextUnvisitedPathGeographicMapCellPosition { _nextUnvisitedPathGeographicMapCellPosition }
  nextUnvisitedPathGeographicMapCellPosition=(value) { _nextUnvisitedPathGeographicMapCellPosition = value }
  afterNextUnvisitedPathGeographicMapCellPosition { _afterNextUnvisitedPathGeographicMapCellPosition }
  afterNextUnvisitedPathGeographicMapCellPosition=(value) { _afterNextUnvisitedPathGeographicMapCellPosition = value }
  waitingOnTargetPath { _waitingOnTargetPath }
  waitingOnTargetPath=(value) { _waitingOnTargetPath = value }
  waitingOnWaypointPath { _waitingOnWaypointPath }
  waitingOnWaypointPath=(value) { _waitingOnWaypointPath = value }
  targetWithoutCachedPathLayerInterface { _targetWithoutCachedPathLayerInterface }
  targetWithoutCachedPathLayerInterface=(value) { _targetWithoutCachedPathLayerInterface = value }
  buildingSteeringVisitor { _buildingSteeringVisitor }
  buildingSteeringVisitor=(value) { _buildingSteeringVisitor = value }

  initFields_UnitWaypointBehavior2() {
    _logUtil = null
    _unitWaypointStrings = null
    _basicColorFactory = null
    _layerDistanceUtil = null
    _pathFindingThreadPool = null
    _progressTimeDelayHelper = null
    _wanderPathsList = null
    _waypointPathRunnable = null
    _sensorRange = 0
    _closeRange = 0
    _nextUnvisitedPathGeographicMapCellPosition = null
    _afterNextUnvisitedPathGeographicMapCellPosition = null
    _waitingOnTargetPath = false
    _waitingOnWaypointPath = false
    _targetWithoutCachedPathLayerInterface = null
    _buildingSteeringVisitor = null
        _logUtil = LogUtil.getInstance()
        _unitWaypointStrings = UnitWaypointStrings.getInstance()
        _basicColorFactory = BasicColorFactory.getInstance()
        _layerDistanceUtil = LayerDistanceUtil.getInstance()
        _pathFindingThreadPool = PathFindingThreadPool.getInstance()
        
        
        
        _sensorRange = 0
        _closeRange = 0
        _nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _waitingOnTargetPath = false
        _waitingOnWaypointPath = false
        _targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        _buildingSteeringVisitor = UnitWaypointBehavior2_BuildingSteeringVisitor.new()
  }
    

    construct new(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        super(ownerAdvancedRTSGameLayer, fakeWaypoint)
        initFields_UnitWaypointBehavior2()
        _progressTimeDelayHelper = TimeDelayHelper.new(5000)
        _wanderPathsList = BasicArrayListD.new()
        var features = Features.getInstance()
        _waypointPathRunnable = (J2MEUtil.isHTML() ? MultipassWaypointPathRunnable.new() : WaypointPathRunnable.new())
    }
    

    initRange(weaponRange) {
        super.initRange(weaponRange)
        _closeRange = weaponRange
        _sensorRange = JR.i32(weaponRange * 4)
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, _closeRange, _sensorRange)
    }
    

    getNextUnvisitedPathGeographicMapCellPosition() {
        return _nextUnvisitedPathGeographicMapCellPosition
    }
    

    isRunning() {
        if (_waypointPathRunnable.isRunning()) {
            return true
        } else {
            return false
        }
    }
    

    processTick(allBinaryLayerManager) {
        if (_waypointPathRunnable.isRunning()) {
            if ((this.waypointPathsListP != UnitWaypointBehavior2.runningWaypointPathList)) {
                _waypointPathRunnable.setRunning(false)
                if (_waitingOnTargetPath) {
                    this.setTargetPath()
                } else if (_waitingOnWaypointPath) {
                    this.setWaypointPath(_waypointPathRunnable.getTargetLayer())
                } else {
                    Fiber.abort(JR.exception("Exception", "Should not happen"))
                }
            } else {
                return
            }
        }
        this.processTargetList()
        if (!_waypointPathRunnable.isRunning()) {
            this.processWaypoint()
        } else {
            return
        }
        if (!_waypointPathRunnable.isRunning()) {
            this.processTargeting()
        } else {
            return
        }
        if (!_waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress()
        } else {
            return
        }
    }
    

    onEnemyMovement(layerInterface) {
        var anotherTargetDistance = _layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface)
        if ((layerInterface == this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance(anotherTargetDistance)
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance)
        }
    }
    

    processPossibleTarget(layerInterface, anotherTargetDistance) {
        var isShorterThanCurrentTargetDistance = (this.getCurrentTargetDistance() > anotherTargetDistance)
        var isCurrentTargetDestroyed = ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && this.currentTargetLayerInterfaceP.isDestroyed())
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if (((this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance)) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTarget(layerInterface, anotherTargetDistance)
        } else if ((this.isCloseRange(layerInterface, anotherTargetDistance) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTarget(layerInterface, anotherTargetDistance)
        }
    }
    

    teleportIfNoProgress() {
        if ((this.isTrackingWaypoint() || this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed())) {
            if ((_progressTimeDelayHelper.isTimeTNT() && (_nextUnvisitedPathGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                this.associatedAdvancedRTSGameLayer.teleportTo(_nextUnvisitedPathGeographicMapCellPosition)
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                var geographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked().get((this.currentGeographicMapCellHistoryP.getSize() - 1))
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
            }
        }
    }
    

    setTarget(layerInterface, anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN)
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface(layerInterface)
        this.setTrackingWaypoint(false)
        this.targetList.clear()
        if ((!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP))) {
            var geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            var pathFindingLayerInterface = (this.currentTargetLayerInterfaceP)
            var waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            var list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            this.setWaypointPathsList(list)
            if ((this.waypointPathsListP == null)) {
                _targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
            } else if ((this.waypointPathsListP.size() != 0)) {
                this.setTargetPath()
            }
        }
    }
    

    setTargetPath() {
        if ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.KILL, _basicColorFactory.ORANGE)
                this.clearTarget()
                return
            }
            if ((this.currentTargetLayerInterfaceP == _waypointPathRunnable.getTargetLayer())) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
            }
        }
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        _nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    }
    

    processWaypoint() {
        var size = this.targetList.size()
        if ((size > 0)) {
            var targetLayer = this.targetList.get(0)
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, _basicColorFactory.YELLOW)
                this.removeWaypoint(targetLayer, _unitWaypointStrings.WAYPOINT_DESTROYED)
            } else {
                var geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if ((this.currentGeographicMapCellHistoryP.isAllVisited2() && (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()))) {
                        var oldWaypointLayer = this.currentTargetLayerInterfaceP
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.ALL_VISITED_SHORT, _basicColorFactory.GREEN)
                        this.removeWaypoint(this.currentTargetLayerInterfaceP, _unitWaypointStrings.ALL_VISITED)
                    }
                } else if (((this.currentTargetLayerInterfaceP == null) || this.waypointOverridesAttacking)) {
                    var list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    this.setWaypointPathsList(list)
                    if ((this.waypointPathsListP == null)) {
                        _waitingOnWaypointPath = true
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.THINKING, _basicColorFactory.GREEN)
                        this.runWaypointPathTask(targetLayer)
                        return
                    }
                    this.setWaypointPath(targetLayer)
                }
            }
        }
    }
    

    wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.WANDERING, _basicColorFactory.RED)
            _wanderPathsList.clear()
            _wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            this.setRandomGeographicMapCellHistory(_wanderPathsList)
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition())
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(_unitWaypointStrings.NEXT_PATH_NODE)
    }
    

    visitIfAtMidPoint(geographicMapCellPosition) {
        var unitLayer = this.associatedAdvancedRTSGameLayer
        if (((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && (_nextUnvisitedPathGeographicMapCellPosition == geographicMapCellPosition))) {
            var point = geographicMapCellPosition.getMidPoint()
            var afterNextPoint = _afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            var beyondMidPoint = true
            if ((geographicMapCellPosition.getColumn() == _afterNextUnvisitedPathGeographicMapCellPosition.getColumn())) {
            } else if ((point.getX() < afterNextPoint.getX())) {
                if (((unitLayer.getXP() + unitLayer.getHalfWidth()) < point.getX())) {
                    beyondMidPoint = false
                }
            } else {
                if (((unitLayer.getXP() + unitLayer.getHalfWidth()) > point.getX())) {
                    beyondMidPoint = false
                }
            }
            if ((geographicMapCellPosition.getRow() == _afterNextUnvisitedPathGeographicMapCellPosition.getRow())) {
            } else if ((point.getY() < afterNextPoint.getY())) {
                if (((unitLayer.getYP() + unitLayer.getHalfHeight()) < point.getY())) {
                    beyondMidPoint = false
                }
            } else {
                if (((unitLayer.getYP() + unitLayer.getHalfHeight()) > point.getY())) {
                    beyondMidPoint = false
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
            }
        }
        return false
    }
    

    processTargetList() {
        _targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        if (true) {
            var index = JR.i32(this.getPossibleTargetList().size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var layerInterface = this.getPossibleTargetList().get(index)
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface)
            } else {
                this.onEnemyMovement(layerInterface)
            }
            }
        }
        if ((_targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance())) {
            _waitingOnTargetPath = true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.THINKING_ABOUT_TARGET, _basicColorFactory.GREEN)
            this.runWaypointPathTask(this.currentTargetLayerInterfaceP)
        }
        this.getPossibleTargetList().clear()
    }
    

    processTargeting() {
        if (((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && ((this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint())))) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.KILL, _basicColorFactory.ORANGE)
                this.clearTarget()
                return
            }
            var dx = 0
            var dy = 0
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition()
                var point = _nextUnvisitedPathGeographicMapCellPosition.getMidPoint()
                dx = ((this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - point.getX())
                dy = ((this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - point.getY())
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (((this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth())) - ((this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())))
                dy = (((this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight())) - ((this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())))
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        } else {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
                this.wander()
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.STOP, _basicColorFactory.YELLOW)
                }
                this.associatedAdvancedRTSGameLayer.allStop()
            }
        }
    }
    

    updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        this.setCurrentPathGeographicMapCellPosition(_nextUnvisitedPathGeographicMapCellPosition)
        _nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited()
        _afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(_nextUnvisitedPathGeographicMapCellPosition)
        if ((this.getCurrentPathGeographicMapCellPosition() != _nextUnvisitedPathGeographicMapCellPosition)) {
            _progressTimeDelayHelper.setStartTimeTNT()
        }
    }
    

    setWaypointPath(waypointLayer) {
        if ((this.waypointPathsListP.size() != 0)) {
            this.setCurrentTargetLayerInterface(waypointLayer)
            var MAX = Integer.MAX_VALUE
            this.setCurrentTargetDistance(MAX)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.ALREADY_THERE_SHORT, _basicColorFactory.YELLOW)
            this.removeWaypoint(waypointLayer, _unitWaypointStrings.ALREADY_THERE)
        }
    }
    

    runWaypointPathTask(waypointLayer) {
        this.setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList)
        if (_waypointPathRunnable.isRunning()) {
            Fiber.abort(JR.exception("Exception", "Should never be running here"))
        }
        _waypointPathRunnable.setRunning(true)
        _waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        _waypointPathRunnable.setTargetLayer(waypointLayer)
        _pathFindingThreadPool.runTask(_waypointPathRunnable)
    }
    

    removeWaypoint(waypointLayer, reason) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.targetList.remove(waypointLayer)
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList)
        if ((this.currentTargetLayerInterfaceP == waypointLayer)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()
        }
    }
    

    clearTarget() {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        var MAX = Integer.MAX_VALUE
        this.setCurrentTargetDistance(MAX)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        var list = this.targetList
        if ((list.size() == 0)) {
            return true
        }
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var layerInterface = list.get(index)
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false
            }
            }
        }
        return true
    }
    

    isCloseRange(layerInterface, targetDistance) {
        return (targetDistance < (_closeRange + layerInterface.getHalfHeight()))
    }
    

    isInSensorRange(layerInterface, targetDistance) {
        return (targetDistance < (_sensorRange + layerInterface.getHalfHeight()))
    }
    

    getCurrentTargetingStateString() {
        var stringBuffer = StringMaker.new()
        if ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(UnitWaypointBehavior2.TARGET_LAYER)
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with ")
            stringBuffer.append(UnitWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.appendint(JR.i32(this.getCurrentTargetDistance()))
        }
        return stringBuffer.toString()
    }
    

    addWaypointFromUser(advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed()) {
            Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(advancedRTSGameLayer)))
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.targetList.clear()
        this.targetList.add(advancedRTSGameLayer)
        this.clearTarget()
    }
    

    addBuildingChase(allbinaryLayer, cellPosition) {
        if (!_buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            _buildingSteeringVisitor.getList().add(allbinaryLayer)
            _buildingSteeringVisitor.getPositionList().add(cellPosition)
        }
        if (!this.getSteeringVisitorList().contains(_buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(_buildingSteeringVisitor)
        }
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    }
}

import "../../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../../org/allbinary/game/layer/SteeringVisitor" for SteeringVisitor
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/MultipassWaypointPathRunnable" for MultipassWaypointPathRunnable
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/WaypointPathRunnable" for WaypointPathRunnable
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/WaypointPathRunnableBase" for WaypointPathRunnableBase
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/waypoint/WaypointBase" for WaypointBase
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/math/LayerDistanceUtil" for LayerDistanceUtil
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/thread/PathFindingThreadPool" for PathFindingThreadPool
import "../../../../../org/allbinary/thread/ThreadPool" for ThreadPool
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../java/lang/Integer" for Integer
import "./UnitWaypointStrings" for UnitWaypointStrings
import "./UnitLayer" for UnitLayer

class UnitWaypointBehavior2_BuildingSteeringVisitor is SteeringVisitor {
  positionList { _positionList }
  positionList=(value) { _positionList = value }

  initFields_UnitWaypointBehavior2_BuildingSteeringVisitor() {
    _positionList = null
            _positionList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_UnitWaypointBehavior2_BuildingSteeringVisitor()
  }
        

        visit(anyType) {
            var logUtil = LogUtil.getInstance()
            var jerror0 = Fiber.new {
                if ((this.getList().size() > 0)) {
                    var allbinaryLayer = this.getList().get(0)
                    var cellPosition = this.getPositionList().get(0)
                    var clear = this.buildingChase(allbinaryLayer, cellPosition)
                    if (clear) {
                        this.getList().clear()
                        _positionList.clear()
                        return NullUtil.getInstance().NULL_OBJECT
                    }
                    return BooleanFactory.getInstance().FALSE
                }
                return NullUtil.getInstance().NULL_OBJECT
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                var commonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
            }
        }
        

        getPositionList() {
            return _positionList
        }
}

