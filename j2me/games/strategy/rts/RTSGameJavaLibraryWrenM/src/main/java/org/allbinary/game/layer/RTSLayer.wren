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
import "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer" for MultiPlayerGameLayer

class RTSLayer is MultiPlayerGameLayer {
    static id { 0 }
    static MAIN_INDEX { 0 }
    static SECONDARY_INDEX { 1 }
  debug { _debug }
  debug=(value) { _debug = value }
  showMoreCaptionStates { _showMoreCaptionStates }
  showMoreCaptionStates=(value) { _showMoreCaptionStates = value }
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  rtsLayer2LogHelper { _rtsLayer2LogHelper }
  rtsLayer2LogHelper=(value) { _rtsLayer2LogHelper = value }
  waypointLogHelperP { _waypointLogHelperP }
  waypointLogHelperP=(value) { _waypointLogHelperP = value }
  waypoint2LogHelperP { _waypoint2LogHelperP }
  waypoint2LogHelperP=(value) { _waypoint2LogHelperP = value }
  waypointRunnableLogHelperP { _waypointRunnableLogHelperP }
  waypointRunnableLogHelperP=(value) { _waypointRunnableLogHelperP = value }
  rtsFormInput { _rtsFormInput }
  rtsFormInput=(value) { _rtsFormInput = value }
  verticleBuildAnimationInterface { _verticleBuildAnimationInterface }
  verticleBuildAnimationInterface=(value) { _verticleBuildAnimationInterface = value }
  rangeAnimation { _rangeAnimation }
  rangeAnimation=(value) { _rangeAnimation = value }
  initRangeAnimation { _initRangeAnimation }
  initRangeAnimation=(value) { _initRangeAnimation = value }
  sensorRangeAnimation { _sensorRangeAnimation }
  sensorRangeAnimation=(value) { _sensorRangeAnimation = value }
  initSensorRangeAnimation { _initSensorRangeAnimation }
  initSensorRangeAnimation=(value) { _initSensorRangeAnimation = value }
  baseAnimationInterface { _baseAnimationInterface }
  baseAnimationInterface=(value) { _baseAnimationInterface = value }
  buildFrameTimeHelper { _buildFrameTimeHelper }
  buildFrameTimeHelper=(value) { _buildFrameTimeHelper = value }
  buildAnimationInterface { _buildAnimationInterface }
  buildAnimationInterface=(value) { _buildAnimationInterface = value }
  animationInterface { _animationInterface }
  animationInterface=(value) { _animationInterface = value }
  initAnimationInterface { _initAnimationInterface }
  initAnimationInterface=(value) { _initAnimationInterface = value }
  indexedButShouldBeRotationAnimationInterface { _indexedButShouldBeRotationAnimationInterface }
  indexedButShouldBeRotationAnimationInterface=(value) { _indexedButShouldBeRotationAnimationInterface = value }
  emptyAnimationInterface { _emptyAnimationInterface }
  emptyAnimationInterface=(value) { _emptyAnimationInterface = value }
  destroyAnimationInterface { _destroyAnimationInterface }
  destroyAnimationInterface=(value) { _destroyAnimationInterface = value }
  fireTimeHelper { _fireTimeHelper }
  fireTimeHelper=(value) { _fireTimeHelper = value }
  rootName { _rootName }
  rootName=(value) { _rootName = value }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }
  BUILD_VALUE { _BUILD_VALUE }
  BUILD_VALUE=(value) { _BUILD_VALUE = value }
  geographicMapCellPositionAreaBase { _geographicMapCellPositionAreaBase }
  geographicMapCellPositionAreaBase=(value) { _geographicMapCellPositionAreaBase = value }
  healthInterface { _healthInterface }
  healthInterface=(value) { _healthInterface = value }
  level { _level }
  level=(value) { _level = value }
  maxLevel { _maxLevel }
  maxLevel=(value) { _maxLevel = value }
  hackVerticleBuild { _hackVerticleBuild }
  hackVerticleBuild=(value) { _hackVerticleBuild = value }
  slightAngle { _slightAngle }
  slightAngle=(value) { _slightAngle = value }
  percentCompleteP { _percentCompleteP }
  percentCompleteP=(value) { _percentCompleteP = value }
  destroyed { _destroyed }
  destroyed=(value) { _destroyed = value }
  selected { _selected }
  selected=(value) { _selected = value }
  rtsLayerUtil { _rtsLayerUtil }
  rtsLayerUtil=(value) { _rtsLayerUtil = value }
  layerDistanceUtil { _layerDistanceUtil }
  layerDistanceUtil=(value) { _layerDistanceUtil = value }

  initFields_RTSLayer() {
    _debug = false
    _showMoreCaptionStates = false
    _inputProcessorArray = null
    _rtsLayer2LogHelper = null
    _waypointLogHelperP = null
    _waypoint2LogHelperP = null
    _waypointRunnableLogHelperP = null
    _rtsFormInput = null
    _verticleBuildAnimationInterface = null
    _rangeAnimation = null
    _initRangeAnimation = null
    _sensorRangeAnimation = null
    _initSensorRangeAnimation = null
    _baseAnimationInterface = null
    _buildFrameTimeHelper = null
    _buildAnimationInterface = null
    _animationInterface = null
    _initAnimationInterface = null
    _indexedButShouldBeRotationAnimationInterface = null
    _emptyAnimationInterface = null
    _destroyAnimationInterface = null
    _fireTimeHelper = null
    _rootName = null
    _hashtable = null
    _BUILD_VALUE = 0
    _geographicMapCellPositionAreaBase = null
    _healthInterface = null
    _level = 0
    _maxLevel = 0
    _hackVerticleBuild = 0
    _slightAngle = 0
    _percentCompleteP = 0
    _destroyed = false
    _selected = false
    _rtsLayerUtil = null
    _layerDistanceUtil = null
        _debug = true
        _showMoreCaptionStates = _debug
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()
        _waypointLogHelperP = WaypointLogHelper.getInstance()
        _waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
        _waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()
        
        
        
        
        
        
        
        _buildFrameTimeHelper = TimeDelayHelper.new(50)
        
        
        
        
        
        
        _fireTimeHelper = TimeDelayHelper.new(700)
        
        _hashtable = StdUtil.getInstance().createHashtable()
        _BUILD_VALUE = 63
        
        _healthInterface = Health.NULL_HEALTH
        _level = 1
        _maxLevel = 1
        _hackVerticleBuild = _BUILD_VALUE
        _slightAngle = 0
        _percentCompleteP = 0
        _destroyed = false
        _selected = false
        _rtsLayerUtil = RTSLayerUtil.getInstance()
        _layerDistanceUtil = LayerDistanceUtil.getInstance()
  }
    

    static createSimulatedInstance(remoteInfo) {
        var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return RTSLayer.new(RemoteInfo.REMOTE_INFO, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition.new())
    }
    

    construct new(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        super(remoteInfo, groupInterface, name, rectangle, viewPosition)
        initFields_RTSLayer()
        this.initInputProcessors()
        _rootName = rootName
        _healthInterface = healthInterface
        _rtsFormInput = rtsFormInput
        this.setPosition(x, y, this.z)
        _verticleBuildAnimationInterface = verticleBuildAnimationInterfaceFactoryInterface.getInstance(0)
        _buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance(0)
        _baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0)
        _emptyAnimationInterface = emptyAnimationInterfaceFactoryInterface.getInstance(0)
        _indexedButShouldBeRotationAnimationInterface = animationInterfaceFactoryInterface.getInstance(0)
        _initAnimationInterface = _indexedButShouldBeRotationAnimationInterface
        _destroyAnimationInterface = proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(_indexedButShouldBeRotationAnimationInterface)
        var animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        _rangeAnimation = animation
        _initRangeAnimation = animation
        _sensorRangeAnimation = animation
        _initSensorRangeAnimation = animation
        _animationInterface = _initAnimationInterface
        _geographicMapCellPositionAreaBase = GeographicMapCellPositionArea.new(this)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var viewPosition2 = this.getViewPosition()
        viewPosition2.setTiledLayer(tiledLayer)
        this.updateWaypointBehavior(geographicMapInterface)
    }
    

    updateWaypointBehavior(geographicMapInterface) {
        _geographicMapCellPositionAreaBase.update(geographicMapInterface)
    }
    

    construct_(rtsPlayerLayerInterface) {
        ViewPositionEventHandler.getInstance().addListener(this)
        _animationInterface = _buildAnimationInterface
        _hackVerticleBuild = 0
    }
    

    select() {
        _rangeAnimation = _initRangeAnimation
        _sensorRangeAnimation = _initSensorRangeAnimation
        this.setSelected(true)
    }
    

    deselect() {
        var animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        _rangeAnimation = animation
        _sensorRangeAnimation = animation
        this.setSelected(false)
    }
    

    setSelected(selected) {
        _selected = selected
    }
    

    isSelected() {
        return _selected
    }
    

    getPercentComplete() {
        return _percentCompleteP
    }
    

    getScrollSelectionForm() {
        return ScrollSelectionForm.getNullScrollSelectionForm()
    }
    

    initInputProcessors() {
        GameInputProcessorUtil.init(_inputProcessorArray)
    }
    

    processBuiltTick(allBinaryLayerManager) {
        _animationInterface = _indexedButShouldBeRotationAnimationInterface
    }
    

    processTick(allBinaryLayerManager) {
        var jerror0 = Fiber.new {
            if (this.isCompleted()) {
                this.processBuiltTick(allBinaryLayerManager)
            } else {
                this.build()
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e)
        }
    }
    

    processInput(layerManager) {
    }
    

    reload() {
    }
    

    onMovement(trackingEvent) {
    }
    

    onMovementFound(trackingEvent) {
    }
    

    paint(graphics) {
        super.paintFirst(graphics)
        var viewPosition = this.getViewPosition()
        var viewX = viewPosition.getX()
        var viewY = viewPosition.getY()
        this.getAnimationInterface().paintXY(graphics, viewX, viewY)
    }
    

    damage(damage, damageType) {
    }
    

    getSourceId() {
        return RTSLayer.id
    }
    

    downgrade() {
        _rtsLayerUtil.downgrade(this)
    }
    

    upgrade() {
        _rtsLayerUtil.upgrade(this)
    }
    

    isCompleted() {
        if ((_hackVerticleBuild < _BUILD_VALUE)) {
            return false
        } else {
            return true
        }
    }
    

    build() {
        if (_buildFrameTimeHelper.isTimeTNT()) {
            _animationInterface = _buildAnimationInterface
            _verticleBuildAnimationInterface.nextFrame()
            _hackVerticleBuild = JR.i32(_hackVerticleBuild + 1)
        }
        _percentCompleteP = JR.idiv(JR.i32(100 * _hackVerticleBuild), _BUILD_VALUE)
        this.getHudPaintable().updateInfo()
    }
    

    isSelfUpgradeable() {
        return true
    }
    

    getCost() {
        return _rtsLayerUtil.getCost(this)
    }
    

    getDowngradeCost() {
        return _rtsLayerUtil.getDowngradeCost(this)
    }
    

    getUpgradeCost() {
        return _rtsLayerUtil.getUpgradeCost(this)
    }
    

    isUpgradeable() {
        if ((this.getLevel() < this.getMaxLevel())) {
            return true
        } else {
            return false
        }
    }
    

    isDowngradeable() {
        if ((this.getLevel() > 1)) {
            return true
        } else {
            return false
        }
    }
    

    getLevel() {
        return _level
    }
    

    setLevel(level) {
        _level = level
    }
    

    getVerticleBuildAnimationInterface() {
        return _verticleBuildAnimationInterface
    }
    

    getAnimationInterface() {
        return _animationInterface
    }
    

    setAnimationInterface(animationInterface) {
        _animationInterface = animationInterface
    }
    

    setTarget(targetGameLayer) {
        var anotherTargetDistance = _layerDistanceUtil.getDistance(this, targetGameLayer)
        var waypointBehaviorBase = this.getWaypointBehavior()
        waypointBehaviorBase.setTargetWithDistance(targetGameLayer, anotherTargetDistance)
    }
    

    createHudPaintable() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getHudPaintable() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getMaxLevel() {
        return _maxLevel
    }
    

    setMaxLevel(maxLevel) {
        _maxLevel = maxLevel
    }
    

    getHealthInterface() {
        return _healthInterface
    }
    

    setHealthInterface(healthInterface) {
        _healthInterface = healthInterface
    }
    

    getRTSFormInput() {
        return _rtsFormInput
    }
    

    isDestroyed() {
        return _destroyed
    }
    

    setDestroyed(destroyed) {
        _destroyed = destroyed
        if (this.isDestroyed()) {
            DestroyedLayerProcessor.getInstance().add(this)
            ViewPositionEventHandler.getInstance().removeListener(this)
        }
    }
    

    getEndGeographicMapCellPositionList() {
        return _geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
    }
    

    getGeographicMapCellPositionArea() {
        return _geographicMapCellPositionAreaBase
    }
    

    shouldHandleStartSameAsEnd() {
        return true
    }
    

    handleCost(ownerLayer) {
    }
    

    getWaypointBehavior() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getParentLayer() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getRTSLayer2LogHelper() {
        return _rtsLayer2LogHelper
    }
    

    getWaypointLogHelper() {
        return _waypointLogHelperP
    }
    

    getWaypoint2LogHelper() {
        return _waypoint2LogHelperP
    }
    

    getWaypointRunnableLogHelper() {
        return _waypointRunnableLogHelperP
    }
    

    shouldAddWaypointFromBuilding() {
        return false
    }
    

    getCaptionAnimationHelper() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isShowMoreCaptionStates() {
        return _showMoreCaptionStates
    }
    

    init(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
    }
    

    getCurrentGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getTopLeftGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getMoveOutOfBuildAreaPath(geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setClosestGeographicMapCellHistory(pathsList) {
    }
    

    teleportTo(geographicMapCellPosition) {
    }
    

    setLoad(resource) {
    }
    

    getSurroundingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    trackTo(reason) {
    }
    

    trackToDXY(dx, dy) {
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        return false
    }
    

    getTrackingEvent() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        return false
    }
    

    allStop() {
    }
    

    static getMinStaticType() {
        return 1
    }
    

    static getMaxStaticType() {
        return 4
    }
    

    static isRTSLayer(layerInterface) {
        if (((layerInterface.getType() >= RTSLayer.getMinStaticType()) && (layerInterface.getType() <= RTSLayer.getMaxStaticType()))) {
            return true
        }
        return false
    }
    

    implmentsTickableInterface() {
        return true
    }
    

    implmentsGameInputInterface() {
        return true
    }
    

    getRootName() {
        return _rootName
    }
    

    getRotationAnimationInterface() {
        return _indexedButShouldBeRotationAnimationInterface
    }
    

    setFrame(index) {
        this.getRotationAnimationInterface().setFrame(index)
    }
    

    setRotationAnimationInterface(rotationAnimationInterface) {
        _indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/animation/Animation" for Animation
import "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../org/allbinary/animation/IndexedAnimation" for IndexedAnimation
import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation
import "../../../../org/allbinary/animation/caption/CaptionAnimationHelperBase" for CaptionAnimationHelperBase
import "../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor" for DestroyedLayerProcessor
import "../../../../org/allbinary/game/health/Health" for Health
import "../../../../org/allbinary/game/identification/Group" for Group
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/game/input/GameInputInterface" for GameInputInterface
import "../../../../org/allbinary/game/input/GameInputProcessor" for GameInputProcessor
import "../../../../org/allbinary/game/input/GameInputProcessorUtil" for GameInputProcessorUtil
import "../../../../org/allbinary/game/input/GameKeyEventSourceInterface" for GameKeyEventSourceInterface
import "../../../../org/allbinary/game/input/InputFactory" for InputFactory
import "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper" for Waypoint2LogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper" for WaypointLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper" for WaypointRunnableLogHelper
import "../../../../org/allbinary/game/tick/TickableInterface" for TickableInterface
import "../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../org/allbinary/view/event/ViewPositionEventHandler" for ViewPositionEventHandler
import "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/LayerDistanceUtil" for LayerDistanceUtil
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "./RTSInterface" for RTSInterface
import "./PathFindingLayerInterface" for PathFindingLayerInterface
import "./RTSLayer2LogHelper" for RTSLayer2LogHelper
import "./GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "./GeographicMapCellPositionArea" for GeographicMapCellPositionArea
import "./AllBinaryTiledLayer" for AllBinaryTiledLayer
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "./RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "./RTSLayerUtil" for RTSLayerUtil
import "./WaypointBehaviorBase" for WaypointBehaviorBase
import "./SelectionHudPaintable" for SelectionHudPaintable

