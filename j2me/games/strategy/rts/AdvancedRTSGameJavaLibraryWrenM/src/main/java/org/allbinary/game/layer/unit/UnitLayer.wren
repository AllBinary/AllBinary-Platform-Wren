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
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer

class UnitLayer is AdvancedRTSGameLayer {
    static partialPositionList {
    if (__partialPositionList_set == null) {
      __partialPositionList_set = true
      __partialPositionList = BasicArrayListS.new(4)
    }
    return __partialPositionList
  }
  static partialPositionList=(value) {
    __partialPositionList_set = true
    __partialPositionList = value
  }
    static SENSOR_RANGE_MULTIPLIER { 6 }
    static MOVE { "Moving" }
  basicColorFactory { _basicColorFactory }
  basicColorFactory=(value) { _basicColorFactory = value }
  groupCommonFactory { _groupCommonFactory }
  groupCommonFactory=(value) { _groupCommonFactory = value }
  layerPartialCellPositionsUtil { _layerPartialCellPositionsUtil }
  layerPartialCellPositionsUtil=(value) { _layerPartialCellPositionsUtil = value }
  layerDistanceUtil { _layerDistanceUtil }
  layerDistanceUtil=(value) { _layerDistanceUtil = value }
  angleFactory { _angleFactory }
  angleFactory=(value) { _angleFactory = value }
  cellPositionFactory { _cellPositionFactory }
  cellPositionFactory=(value) { _cellPositionFactory = value }
  maxResourceLoad { _maxResourceLoad }
  maxResourceLoad=(value) { _maxResourceLoad = value }
  vehicleProperties { _vehicleProperties }
  vehicleProperties=(value) { _vehicleProperties = value }
  accelerationBasicDecimal { _accelerationBasicDecimal }
  accelerationBasicDecimal=(value) { _accelerationBasicDecimal = value }
  decelerationBasicDecimal { _decelerationBasicDecimal }
  decelerationBasicDecimal=(value) { _decelerationBasicDecimal = value }
  trackingEvent { _trackingEvent }
  trackingEvent=(value) { _trackingEvent = value }
  damageFloaters { _damageFloaters }
  damageFloaters=(value) { _damageFloaters = value }
  damageFloatersPaintableInterface { _damageFloatersPaintableInterface }
  damageFloatersPaintableInterface=(value) { _damageFloatersPaintableInterface = value }
  healthBar { _healthBar }
  healthBar=(value) { _healthBar = value }
  moveSoundInterface { _moveSoundInterface }
  moveSoundInterface=(value) { _moveSoundInterface = value }
  initResourceAnimation { _initResourceAnimation }
  initResourceAnimation=(value) { _initResourceAnimation = value }
  resourceAnimation { _resourceAnimation }
  resourceAnimation=(value) { _resourceAnimation = value }
  initPathAnimation { _initPathAnimation }
  initPathAnimation=(value) { _initPathAnimation = value }
  pathAnimation { _pathAnimation }
  pathAnimation=(value) { _pathAnimation = value }
  captionAnimationHelper { _captionAnimationHelper }
  captionAnimationHelper=(value) { _captionAnimationHelper = value }
  decalAnimation { _decalAnimation }
  decalAnimation=(value) { _decalAnimation = value }
  waypointLayerInterfaceFactoryInterface { _waypointLayerInterfaceFactoryInterface }
  waypointLayerInterfaceFactoryInterface=(value) { _waypointLayerInterfaceFactoryInterface = value }
  resourceLoad { _resourceLoad }
  resourceLoad=(value) { _resourceLoad = value }
  weaponRange { _weaponRange }
  weaponRange=(value) { _weaponRange = value }
  rtsLogHelper { _rtsLogHelper }
  rtsLogHelper=(value) { _rtsLogHelper = value }
  rotationAnimationInterfaceP { _rotationAnimationInterfaceP }
  rotationAnimationInterfaceP=(value) { _rotationAnimationInterfaceP = value }
  movementAngle { _movementAngle }
  movementAngle=(value) { _movementAngle = value }
  steeringInsideGeographicMapCellPosition { _steeringInsideGeographicMapCellPosition }
  steeringInsideGeographicMapCellPosition=(value) { _steeringInsideGeographicMapCellPosition = value }
  sensorGeographicMapCellPositionList { _sensorGeographicMapCellPositionList }
  sensorGeographicMapCellPositionList=(value) { _sensorGeographicMapCellPositionList = value }
  CAPITAL_EVENT { _CAPITAL_EVENT }
  CAPITAL_EVENT=(value) { _CAPITAL_EVENT = value }

  initFields_UnitLayer() {
    _basicColorFactory = null
    _groupCommonFactory = null
    _layerPartialCellPositionsUtil = null
    _layerDistanceUtil = null
    _angleFactory = null
    _cellPositionFactory = null
    _maxResourceLoad = 0
    _vehicleProperties = null
    _accelerationBasicDecimal = null
    _decelerationBasicDecimal = null
    _trackingEvent = null
    _damageFloaters = null
    _damageFloatersPaintableInterface = null
    _healthBar = null
    _moveSoundInterface = null
    _initResourceAnimation = null
    _resourceAnimation = null
    _initPathAnimation = null
    _pathAnimation = null
    _captionAnimationHelper = null
    _decalAnimation = null
    _waypointLayerInterfaceFactoryInterface = null
    _resourceLoad = 0
    _weaponRange = 0
    _rtsLogHelper = null
    _rotationAnimationInterfaceP = null
    _movementAngle = null
    _steeringInsideGeographicMapCellPosition = null
    _sensorGeographicMapCellPositionList = null
    _CAPITAL_EVENT = null
        _basicColorFactory = BasicColorFactory.getInstance()
        _groupCommonFactory = GroupCommonFactory.getInstance()
        _layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance()
        _layerDistanceUtil = LayerDistanceUtil.getInstance()
        _angleFactory = AngleFactory.getInstance()
        _cellPositionFactory = CellPositionFactory.getInstance()
        
        
        _accelerationBasicDecimal = BasicDecimal.new(1600)
        _decelerationBasicDecimal = BasicDecimal.new(-1000)
        
        _damageFloaters = null
        _damageFloatersPaintableInterface = null
        _healthBar = null
        
        
        _resourceAnimation = NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)
        
        _pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        _captionAnimationHelper = CaptionAnimationHelper.new(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LayerCaptionResources.getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0)
        
        
        _resourceLoad = 0
        _weaponRange = 0
        _rtsLogHelper = RTSLayerLogHelper.getInstance()
        
        _movementAngle = _angleFactory.NOT_ANGLE
        _steeringInsideGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _sensorGeographicMapCellPositionList = BasicArrayListD.new()
        _CAPITAL_EVENT = CapitalEvent.new(this)
  }
    

    construct new(jargs) {
    var remoteInfo = jargs[0]
    var parentLayer = jargs[1]
    var advancedRTSProperties = jargs[2]
    var groupInterface = jargs[3]
    var rootName = jargs[4]
    var name = jargs[5]
    var vehicleProperties = jargs[6]
    var healthInterface = jargs[7]
    var maxResourceLoad = jargs[8]
    var moveSoundInterface = jargs[9]
    var waypointLayerInterfaceFactoryInterface = jargs[10]
    var animationInterfaceFactoryInterface = jargs[11]
    var emptyAnimationInterfaceFactoryInterface = jargs[12]
    var baseAnimationInterfaceFactoryInterface = jargs[13]
    var buildAnimationInterfaceFactoryInterface = jargs[14]
    var verticleBuildAnimationInterfaceFactoryInterface = jargs[15]
    var decalAnimationInterfaceFactoryInterface = jargs[16]
    var resourceAnimationInterfaceFactoryInterface = jargs[17]
    var proceduralAnimationInterfaceFactoryInterface = jargs[18]
    var rectangle = jargs[19]
    var direction = jargs[20]
    var x = jargs[21]
    var y = jargs[22]
    var z = jargs[23]
    var viewPosition = jargs[24]
        super([remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput.new(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition])
        initFields_UnitLayer()
        this.setCollidableInferface(CollidableUnitBehavior.new(true))
        _waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface
        _maxResourceLoad = maxResourceLoad.shortValue()
        _moveSoundInterface = moveSoundInterface
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            _damageFloaters = PtsDamageFloaters.new(this)
            _damageFloatersPaintableInterface = _damageFloaters
        } else {
            _damageFloatersPaintableInterface = NullPaintable.getInstance()
            _damageFloaters = DamageFloaters.new()
        }
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            _healthBar = HealthBar.new(this, this.getHealthInterface(), HealthBarTwodAnimation.new(this, BasicHudFactory.getInstance().BOTTOMLEFT), -1)
        } else {
            _healthBar = NullPaintable.getInstance()
        }
        _decalAnimation = decalAnimationInterfaceFactoryInterface.getInstance(0)
        _initResourceAnimation = resourceAnimationInterfaceFactoryInterface.getInstance(0)
        _initResourceAnimation.setFrameByDirection(direction)
        _decalAnimation.setFrameByDirection(direction)
        _rotationAnimationInterfaceP = this.indexedButShouldBeRotationAnimationInterface
        _rotationAnimationInterfaceP.setFrameByDirection(direction)
        this.setMaxLevel(12)
        _vehicleProperties = vehicleProperties
        _trackingEvent = TrackingEvent.new(this)
        _initPathAnimation = PathAnimation.new(this, LinePathRelativeAnimation.getInstance())
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        _initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
    }
    

    updateWaypointBehavior(geographicMapInterface) {
        var hashtable = StdUtil.getInstance().createHashtable()
        hashtable.put(_groupCommonFactory.ID, this.getGroupInterface())
        hashtable.put(Layer.ID, this)
        hashtable.put(AllBinaryGameLayerManager.ID, this.allBinaryGameLayerManagerP)
        this.setWaypointBehavior(UnitWaypointBehavior2.new(this, _waypointLayerInterfaceFactoryInterface.getNextInstance(hashtable, this.x, this.y, this.z)))
        var features = Features.getInstance()
        var waypoint = (J2MEUtil.isHTML() ? MultipassNoCacheWaypoint.new(this, AttackSound.getInstance()) : NoCacheWaypoint.new(this, AttackSound.getInstance()))
        this.getWaypointBehavior().setWaypoint(waypoint)
        super.updateWaypointBehavior(geographicMapInterface)
        this.initRangeHack()
    }
    

    construct_(rtsPlayerLayerInterface) {
        super.construct_(rtsPlayerLayerInterface)
        TrackingEventHandler.getInstance().addListenerInterface(this)
        WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).addListenerInterface(this.getUnitWaypointBehavior())
        BuildingEventHandler.getInstance().addListenerInterface(this)
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition())
        this.updateSensorGeographicMapCellPositionList()
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition())
    }
    

    updateSensorGeographicMapCellPositionList() {
        if (VisibleCellPositionsSingleton.getInstance().shouldProcess()) {
            var currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition()
            _sensorGeographicMapCellPositionList.clear()
            _sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition)
            var sensorRange = JR.i32(_weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER)
            var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
            var totalCells = (((sensorRange / tiledLayer.getCellHeight())) / 2)
            var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
            var column = currentGeographicMapCellPosition.getColumn()
            var row = currentGeographicMapCellPosition.getRow()
            var lastColumn = JR.i32(column + totalCells)
            var lastRow = JR.i32(row + totalCells)
            if ((lastColumn > tiledLayer.getColumns())) {
                lastColumn = tiledLayer.getColumns()
            }
            if ((lastRow > tiledLayer.getRows())) {
                lastRow = tiledLayer.getRows()
            }
            var firstColumn = JR.i32(column - totalCells)
            var firstRow = JR.i32(row - totalCells)
            if ((firstColumn < 0)) {
                firstColumn = 0
            }
            if ((firstRow < 0)) {
                firstRow = 0
            }
            if (true) {
                var index = JR.i32(lastColumn - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= firstColumn))) break
                if (true) {
                    var index2 = JR.i32(lastRow - 1)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 - 1)
                        }
                        jfirst = false
                        if (!((index2 >= firstRow))) break
                    var geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2)
                    if (!_sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)) {
                        _sensorGeographicMapCellPositionList.add(geographicMapCellPosition)
                    }
                    }
                }
                }
            }
        }
    }
    

    getSensorGeographicMapCellPositionList() {
        return _sensorGeographicMapCellPositionList
    }
    

    select() {
        _pathAnimation = _initPathAnimation
        super.select()
    }
    

    deselect() {
        _pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        super.deselect()
    }
    

    setSelected(selected) {
        super.setSelected(selected)
        if (selected) {
            if (this.debug) {
                _rtsLogHelper = RTSLayerSelectedLogHelper.getInstance()
            }
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance()
        } else {
            if (this.debug) {
                _rtsLogHelper = RTSLayerLogHelper.getInstance()
            }
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()
        }
    }
    

    setClosestGeographicMapCellHistory(pathsList) {
        _rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList)
        var closestIndex = -1
        var shortestDistance = Integer.MAX_VALUE
        var currentDistance = Integer.MAX_VALUE
        if (true) {
            var index = JR.i32(pathsList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var geographicMapCellPositionBasicArrayList = pathsList.get(index)
            var geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get(JR.i32(geographicMapCellPositionBasicArrayList.size() - 1))
            currentDistance = _layerDistanceUtil.getDistanceAt(this, geographicMapCellPosition.getMidPoint())
            if ((currentDistance < shortestDistance)) {
                shortestDistance = currentDistance
                closestIndex = index
            }
            }
        }
        if ((closestIndex >= 0)) {
            var geographicMapCellPositionBasicArrayList = pathsList.get(closestIndex)
            var geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get(0)
            this.teleportTo(geographicMapCellPosition)
        }
    }
    

    init(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList)
    }
    

    onMovement(trackingEvent) {
        var jerror0 = Fiber.new {
            var layerInterface = trackingEvent.getLayerInterface()
            if ((layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])) {
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)
                layerInterface.onMovementFound(this.getTrackingEvent())
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e)
        }
    }
    

    onMovementFound(trackingEvent) {
        var layerInterface = trackingEvent.getLayerInterface()
        if ((layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])) {
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)
        }
    }
    

    initRangeHack() {
        var basicWeaponPart = this.getPartInterfaceArray()[0]
        var weaponProperties = basicWeaponPart.getWeaponProperties()
        _weaponRange = weaponProperties.getRange()
        this.initRangeAnimation = AdjustedCircleAnimation.createW(_weaponRange, _weaponRange, this.getWidth(), _basicColorFactory.GREEN)
        var sensorRange = JR.i32(_weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER)
        this.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, this.getWidth(), _basicColorFactory.RED)
        this.getUnitWaypointBehavior().initRange(_weaponRange)
        this.fireTimeHelper.delay = (JR.i32(weaponProperties.getReloadTime()))
    }
    

    processBuiltTick(allBinaryLayerManager) {
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                var currentFrame = this.destroyAnimationInterface.getFrame()
                var size = (this.destroyAnimationInterface.getSize() - 1)
                if ((currentFrame == size)) {
                    if (!this.getHealthInterface().isAlive()) {
                        this.setDestroyed(true)
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame()
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface)
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                this.shakeListener.onSmallShakeEvent()
                this.vibration.vibrate(this.duration, 0, 0)
                this.setReadyForExplosion(true)
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager)
        }
        _captionAnimationHelper.tick()
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager)
    }
    

    teleportTo(geographicMapCellPosition) {
        var point = geographicMapCellPosition.getMidPoint()
        this.setPosition((point.getX() - this.getHalfWidth()), (point.getY() - this.getHalfHeight()), this.z)
    }
    

    getCurrentGeographicMapCellPosition() {
        var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY((this.x + this.getHalfWidth()), (this.y + this.getHalfHeight()))
        var raceTrackGeographicMap = geographicMapInterface
        if (!raceTrackGeographicMap.isValid(geographicMapCellPosition)) {
            Fiber.abort(JR.exception("Exception", "Position is not really on the map: " + JR.str(geographicMapCellPosition)))
        }
        return geographicMapCellPosition
    }
    

    fire(layerManager, gameKeyEvent) {
        if (this.fireTimeHelper.isTimeTNT()) {
            this.fireAll(layerManager)
        } else {
            this.reload()
        }
    }
    

    left() {
        _initResourceAnimation.previousRotation()
        _decalAnimation.previousRotation()
        _rotationAnimationInterfaceP.previousRotation()
    }
    

    right() {
        _initResourceAnimation.nextRotation()
        _decalAnimation.nextRotation()
        _rotationAnimationInterfaceP.nextRotation()
    }
    

    down() {
        var velocityProperties = this.getVehicleProperties().getVelocityProperties()
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(_decelerationBasicDecimal)
        }
    }
    

    up() {
        var velocityProperties = this.getVehicleProperties().getVelocityProperties()
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(_accelerationBasicDecimal)
        }
    }
    

    initInputProcessors() {
        this.inputProcessorArray[Canvas.RIGHT] = SpecialRightGameInputProcessor.new(this)
        this.inputProcessorArray[Canvas.LEFT] = SpecialLeftGameInputProcessor.new(this)
        this.inputProcessorArray[Canvas.KEY_NUM0] = SpecialFireGameInputProcessor.new(this)
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.KEY_NUM0]
        this.inputProcessorArray[Canvas.DOWN] = SpecialDownGameInputProcessor.new(this)
        this.inputProcessorArray[Canvas.UP] = SpecialUpGameInputProcessor.new(this)
        super.initInputProcessors()
    }
    

    processInput(layerManager) {
        var list = this.getGameKeyEventList()
        var size = list.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var anyType = list.get(index)
            var key = GameKeyEventUtil.getKey(anyType)
            this.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent.NONE)
            }
        }
        list.clear()
        this.groundFriction()
        this.move()
    }
    

    accelerate(accelerate) {
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), JR.i32(_rotationAnimationInterfaceP.getAngleInfoP().getAngle()), 90)
    }
    

    fireAll(layerManager) {
        var angleInfo = _rotationAnimationInterfaceP.getAngleInfoP()
        var angle = JR.i32(((angleInfo.getAngle() + this.slightAngle)))
        this.hashtable.put(SmallIntegerSingletonFactory.getInstance().getAt(1), SmallIntegerSingletonFactory.getInstance().getAt(JR.i32(AngleFactory.getInstance().getAt(angle).getValue())))
        var salvoInterface = this.getPartInterfaceArray()[0]
        salvoInterface.process(layerManager, JR.i16(angle), JR.i16(90))
    }
    

    downgrade() {
        if ((this.getLevel() > 1)) {
            super.downgrade()
        }
    }
    

    upgrade() {
        super.upgrade()
        this.initRangeHack()
    }
    

    groundFriction() {
        var vehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties()
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator())
    }
    

    trackTo(reason) {
        var waypointBehaviorBase = this.waypointBehaviorBase
        var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        var point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint()
        var dx = (((this.getXP() + this.getHalfWidth())) - point.getX())
        var dy = (((this.getYP() + this.getHalfHeight())) - point.getY())
        _rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        this.trackToDXY(dx, dy)
    }
    

    trackToDXY(dx, dy) {
        var angleOfTarget = 0
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget)
    }
    

    turnTo(dx, dy, targetAngle) {
        var waypointBehaviorBase = this.waypointBehaviorBase
        var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        var evading = false
        if ((this.getUnitWaypointBehavior().getSensorAction() == SensorActionFactory.getInstance().EVADE)) {
            _rtsLogHelper.evade(this)
            evading = true
            targetAngle = JR.i32(targetAngle + 180)
        }
        var angleInfo = _rotationAnimationInterfaceP.getAngleInfoP()
        var angle = FrameUtil.getInstance().adjustAngleToFrameAngle((angleInfo.getAngle() - 270))
        _rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, _movementAngle, evading, targetAngle)
        var gameKeyEventFactory = GameKeyEventFactory.getInstance()
        if (((dx == 0) && (dy == 0))) {
            _rtsLogHelper.doneMoving(this)
            return true
        } else if (((JR.i32(_movementAngle.getValue())) == angle)) {
            if (((dx > 0) && (_movementAngle == _angleFactory.LEFT))) {
                _rtsLogHelper.movingLeft(this)
                return false
            }
            if (((dx < 0) && (_movementAngle == _angleFactory.RIGHT))) {
                _rtsLogHelper.movingRight(this)
                return false
            }
            if (((dy > 0) && (_movementAngle == _angleFactory.UP))) {
                _rtsLogHelper.movingUp(this)
                return false
            }
            if (((dy < 0) && (_movementAngle == _angleFactory.DOWN))) {
                _rtsLogHelper.movingDown(this)
                return false
            }
            _rtsLogHelper.currentMoveEnded(this)
            if (((_movementAngle == _angleFactory.LEFT) || (_movementAngle == _angleFactory.RIGHT))) {
                this.handleDeltalY(dx, dy)
            } else if (((_movementAngle == _angleFactory.UP) || (_movementAngle == _angleFactory.DOWN))) {
                this.handleDeltalX(dx, dy)
            }
            return true
        } else {
            if ((nextUnvisitedPathGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                if ((_steeringInsideGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition)) {
                    if ((((dx).abs > (dy).abs) && (dy != 0))) {
                        this.handleDeltalY(dx, dy)
                    } else if ((dx != 0)) {
                        this.handleDeltalX(dx, dy)
                    } else {
                        this.handleDeltalY(dx, dy)
                    }
                }
                var deltaAngle2 = (_movementAngle.getValue() - angle)
                if ((deltaAngle2 > 0)) {
                    _rtsLogHelper.rotateRight(this)
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                } else {
                    _rtsLogHelper.rotateLeft(this)
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                }
                return true
            } else {
                _rtsLogHelper.noRotation(this)
            }
            return false
        }
    }
    

    handleDeltalX(dx, dy) {
        var waypointBehaviorBase = this.waypointBehaviorBase
        var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        if ((dx > 0)) {
            _movementAngle = _angleFactory.LEFT
            _steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        } else {
            _movementAngle = _angleFactory.RIGHT
            _steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        }
        _rtsLogHelper.handle(this, _movementAngle)
    }
    

    handleDeltalY(dx, dy) {
        var waypointBehaviorBase = this.waypointBehaviorBase
        var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        if ((dy > 0)) {
            _movementAngle = _angleFactory.UP
            _steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        } else {
            _movementAngle = _angleFactory.DOWN
            _steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        }
        _rtsLogHelper.handle(this, _movementAngle)
    }
    

    trackToDXYTargetAngle(dx, dy, targetAngle) {
        var list = this.getUnitWaypointBehavior().getSteeringVisitorList()
        if ((list.size() > 0)) {
            if (true) {
                var index = JR.i32(list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var steeringVisitor = list.get(index)
                var anyType = steeringVisitor.visit(this)
                if ((anyType == null)) {
                    list.removeAt(index)
                }
                }
            }
            this.fireOrMove()
        } else if (!this.turnTo(dx, dy, targetAngle)) {
            this.fireOrMove()
        }
    }
    

    fireOrMove() {
        var gameKeyEventFactory = GameKeyEventFactory.getInstance()
        if (this.getUnitWaypointBehavior().needToMove()) {
            this.rtsLayer2LogHelper.steeringUp(this)
            if ((this.showMoreCaptionStates && !_captionAnimationHelper.isShowing())) {
                _captionAnimationHelper.update(UnitLayer.MOVE, _basicColorFactory.GREEN)
            }
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.UP))
        } else {
            _captionAnimationHelper.update(CommonPhoneStrings.getInstance().FIRE, _basicColorFactory.RED)
            this.rtsLayer2LogHelper.steeringFireOrStop(this)
            this.allStop()
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.KEY_NUM0))
            TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent())
        }
    }
    

    move() {
        var jerror1 = Fiber.new {
            var velocityProperties = this.getVehicleProperties().getVelocityProperties()
            var velocityXScaled = velocityProperties.getVelocityXBasicDecimalP().getScaled()
            var velocityYScaled = velocityProperties.getVelocityYBasicDecimalP().getScaled()
            this.getUnitWaypointBehavior().move()
            if (((velocityXScaled != 0) || (velocityYScaled != 0))) {
                this.getUnitWaypointBehavior().setMoving(true)
                var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
                var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                _layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, JR.i32(velocityXScaled), JR.i32(velocityYScaled), UnitLayer.getPartialpositionlist())
                var cellPosition = DropCellPositionHistory.getInstance().getCellPositionWithDrop(UnitLayer.getPartialpositionlist())
                if ((cellPosition == _cellPositionFactory.NONE)) {
                    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    var tiledLayerUtil = TiledLayerUtil.getInstance()
                    var x = (this.x + JR.i32(velocityXScaled))
                    var y = (this.y + JR.i32(velocityYScaled))
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth())
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight())
                    this.setPosition(x, y, this.z)
                } else {
                    var allbinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(cellPosition)
                    this.getUnitWaypointBehavior().setMovingFromStopped(false)
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition)
                }
            }
            if (this.getUnitWaypointBehavior().isMoving()) {
                TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent())
            } else {
                this.getUnitWaypointBehavior().setMovingFromStopped(false)
            }
            if ((this.getUnitWaypointBehavior().isMovingFromStopped() && this.isVisible())) {
                SecondaryPlayerQueueFactory.getInstance().add(_moveSoundInterface)
            }
        }.try()
        if (jerror1 != null) {
            var e = jerror1
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e)
        }
    }
    

    allStop() {
        var velocityProperties = this.getVehicleProperties().getVelocityProperties()
        velocityProperties.getVelocityXBasicDecimalP().setint(0)
        velocityProperties.getVelocityYBasicDecimalP().setint(0)
    }
    

    paint(graphics) {
        if (this.isVisible()) {
            super.paint(graphics)
            var viewPosition = this.getViewPosition()
            var viewX = viewPosition.getX()
            var viewY = viewPosition.getY()
            _decalAnimation.paintXY(graphics, viewX, viewY)
            this.rangeAnimation.paintXY(graphics, viewX, viewY)
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY)
            _damageFloatersPaintableInterface.paint(graphics)
            _healthBar.paint(graphics)
            _captionAnimationHelper.paintXY(graphics, viewX, viewY)
            _pathAnimation.paintXY(graphics, viewX, viewY)
            _resourceAnimation.paintXY(graphics, viewX, viewY)
        }
    }
    

    onBuildingEvent(event) {
        var buildingLayer = event.getRtsLayer()
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer)
    }
    

    getVehicleProperties() {
        return _vehicleProperties
    }
    

    damage(damage, damageType) {
        super.damage(damage, damageType)
        _damageFloaters.add(damage)
        if ((damage > 0)) {
            this.getHealthInterface().damage(damage)
        }
    }
    

    getDamage(damageType) {
        return 0
    }
    

    setDestroyed(destroyed) {
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed")
        super.setDestroyed(destroyed)
        if (this.isDestroyed()) {
            WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).removeListener(this.getUnitWaypointBehavior())
            TrackingEventHandler.getInstance().removeListener(this)
            BuildingEventHandler.getInstance().removeListener(this)
            if (!this.getHealthInterface().isAlive()) {
                var damage = this.getHealthInterface().getMaxHealth()
                if ((damage > 10)) {
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                    if ((damage < 100)) {
                        this.shakeListener.onSmallShakeEvent()
                        this.vibration.vibrate(this.duration, 0, 0)
                    } else if ((damage < 1000)) {
                        this.shakeListener.onMediumShakeEvent()
                        this.vibration.vibrate((this.duration * 2), 0, 0)
                    } else if ((damage < 3000)) {
                        this.shakeListener.onLargeShakeEvent()
                        this.vibration.vibrate((this.duration * 4), 0, 0)
                    }
                }
            }
        }
    }
    

    getLoad() {
        return _resourceLoad
    }
    

    clearResourceAnimation() {
        _resourceAnimation = NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)
    }
    

    setLoad(resource) {
        if ((resource > 0)) {
            _resourceAnimation = _initResourceAnimation
        } else {
            this.clearResourceAnimation()
        }
        _resourceLoad = resource
    }
    

    addLoad(resource) {
        _resourceLoad = JR.i32(_resourceLoad + resource)
    }
    

    handleCost(ownerLayer) {
        if ((this.getLoad() > 0)) {
            _CAPITAL_EVENT.setValue(this.getLoad())
            CapitalEventHandlerFactory.getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(_CAPITAL_EVENT)
            this.setLoad(0)
        }
    }
    

    createHudPaintable() {
        var rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance()
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(this)
        return rtsLayerHudPaintable
    }
    

    getHudPaintable() {
        var rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance()
        return rtsLayerHudPaintable
    }
    

    getType() {
        return 1
    }
    

    static getStaticType() {
        return 1
    }
    

    getUnitWaypointBehavior() {
        return this.getWaypointBehavior()
    }
    

    getTrackingEvent() {
        return _trackingEvent
    }
    

    getCaptionAnimationHelper() {
        return _captionAnimationHelper
    }
    

    isSelfUpgradeable() {
        return false
    }
    

    getMaxResourceLoad() {
        return _maxResourceLoad
    }
    

    static getPartialpositionlist() {
        return UnitLayer.partialPositionList
    }
}

import "../../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../../org/allbinary/ag/weapon/media/audio/ExplosionBasicSound" for ExplosionBasicSound
import "../../../../../org/allbinary/animation/Animation" for Animation
import "../../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" for FeaturedAnimationInterfaceFactoryInterfaceFactory
import "../../../../../org/allbinary/animation/IndexedAnimation" for IndexedAnimation
import "../../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation
import "../../../../../org/allbinary/animation/caption/CaptionAnimationHelper" for CaptionAnimationHelper
import "../../../../../org/allbinary/animation/caption/CaptionAnimationHelperBase" for CaptionAnimationHelperBase
import "../../../../../org/allbinary/animation/vector/AdjustedCircleAnimation" for AdjustedCircleAnimation
import "../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../org/allbinary/game/combat/damage/DamageFloaters" for DamageFloaters
import "../../../../../org/allbinary/game/combat/damage/PtsDamageFloaters" for PtsDamageFloaters
import "../../../../../org/allbinary/game/combat/weapon/WeaponProperties" for WeaponProperties
import "../../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" for BasicHudFactory
import "../../../../../org/allbinary/game/health/Health" for Health
import "../../../../../org/allbinary/game/health/HealthBar" for HealthBar
import "../../../../../org/allbinary/game/health/HealthBarTwodAnimation" for HealthBarTwodAnimation
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/identification/GroupCommonFactory" for GroupCommonFactory
import "../../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" for GameKeyEventFactory
import "../../../../../org/allbinary/game/input/event/GameKeyEventUtil" for GameKeyEventUtil
import "../../../../../org/allbinary/game/input/form/VisibleCellPositionsSingleton" for VisibleCellPositionsSingleton
import "../../../../../org/allbinary/game/input/form/WaypointRTSFormInput" for WaypointRTSFormInput
import "../../../../../org/allbinary/game/layer/AdvancedRTSProperties" for AdvancedRTSProperties
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/layer/LayerCaptionResources" for LayerCaptionResources
import "../../../../../org/allbinary/game/layer/LinePathRelativeAnimation" for LinePathRelativeAnimation
import "../../../../../org/allbinary/game/layer/PathAnimation" for PathAnimation
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayer2LogHelper" for RTSLayer2LogHelper
import "../../../../../org/allbinary/game/layer/RTSLayer2SelectedLogHelper" for RTSLayer2SelectedLogHelper
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/RTSLayerHudPaintable" for RTSLayerHudPaintable
import "../../../../../org/allbinary/game/layer/RTSLayerLogHelper" for RTSLayerLogHelper
import "../../../../../org/allbinary/game/layer/RTSLayerSelectedLogHelper" for RTSLayerSelectedLogHelper
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/SelectionHudPaintable" for SelectionHudPaintable
import "../../../../../org/allbinary/game/layer/SensorActionFactory" for SensorActionFactory
import "../../../../../org/allbinary/game/layer/SteeringVisitor" for SteeringVisitor
import "../../../../../org/allbinary/game/layer/TiledLayerUtil" for TiledLayerUtil
import "../../../../../org/allbinary/game/layer/VehicleFrictionProperties" for VehicleFrictionProperties
import "../../../../../org/allbinary/game/layer/VehicleProperties" for VehicleProperties
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/game/layer/building/BuildingLayer" for BuildingLayer
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventHandler" for BuildingEventHandler
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface" for BuildingEventListenerInterface
import "../../../../../org/allbinary/game/layer/capital/event/CapitalEvent" for CapitalEvent
import "../../../../../org/allbinary/game/layer/capital/event/CapitalEventHandlerFactory" for CapitalEventHandlerFactory
import "../../../../../org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil" for LayerPartialCellPositionsUtil
import "../../../../../org/allbinary/game/layer/special/SpecialDownGameInputProcessor" for SpecialDownGameInputProcessor
import "../../../../../org/allbinary/game/layer/special/SpecialFireGameInputProcessor" for SpecialFireGameInputProcessor
import "../../../../../org/allbinary/game/layer/special/SpecialLeftGameInputProcessor" for SpecialLeftGameInputProcessor
import "../../../../../org/allbinary/game/layer/special/SpecialRightGameInputProcessor" for SpecialRightGameInputProcessor
import "../../../../../org/allbinary/game/layer/special/SpecialUpGameInputProcessor" for SpecialUpGameInputProcessor
import "../../../../../org/allbinary/game/layer/waypoint/MultipassNoCacheWaypoint" for MultipassNoCacheWaypoint
import "../../../../../org/allbinary/game/layer/waypoint/NoCacheWaypoint" for NoCacheWaypoint
import "../../../../../org/allbinary/game/layer/waypoint/WaypointBase" for WaypointBase
import "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory" for WaypointEventHandlerFactory
import "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../../org/allbinary/game/part/weapon/BasicWeaponPart" for BasicWeaponPart
import "../../../../../org/allbinary/game/part/weapon/SalvoInterface" for SalvoInterface
import "../../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "../../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface" for TrackingEventListenerInterface
import "../../../../../org/allbinary/graphics/CellPositionFactory" for CellPositionFactory
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface" for LayerInterfaceFactoryInterface
import "../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../org/allbinary/logic/math/BasicDecimal" for BasicDecimal
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/math/AngleFactory" for AngleFactory
import "../../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../../org/allbinary/math/FrameUtil" for FrameUtil
import "../../../../../org/allbinary/math/LayerDistanceUtil" for LayerDistanceUtil
import "../../../../../org/allbinary/math/NamedAngle" for NamedAngle
import "../../../../../org/allbinary/media/audio/AttackSound" for AttackSound
import "../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../../org/allbinary/media/audio/Sound" for Sound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap" for RaceTrackGeographicMap
import "../../../../../org/allbinary/string/CommonPhoneStrings" for CommonPhoneStrings
import "../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "../../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "../../../../../java/lang/Integer" for Integer
import "../../../../../java/lang/Math" for Math
import "./CollidableUnitBehavior" for CollidableUnitBehavior
import "./UnitWaypointBehavior2" for UnitWaypointBehavior2
import "./UnitWaypointBehavior" for UnitWaypointBehavior

