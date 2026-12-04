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
// package org.allbinary.game.layer.building

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer

class BuildingLayer is AdvancedRTSGameLayer {
  buildingLevelCost { _buildingLevelCost }
  buildingLevelCost=(value) { _buildingLevelCost = value }
  productivity { _productivity }
  productivity=(value) { _productivity = value }
  efficiency { _efficiency }
  efficiency=(value) { _efficiency = value }
  efficiencyPerLevel { _efficiencyPerLevel }
  efficiencyPerLevel=(value) { _efficiencyPerLevel = value }
  trackingEvent { _trackingEvent }
  trackingEvent=(value) { _trackingEvent = value }
  damageFloaters { _damageFloaters }
  damageFloaters=(value) { _damageFloaters = value }
  damageFloatersPaintableInterface { _damageFloatersPaintableInterface }
  damageFloatersPaintableInterface=(value) { _damageFloatersPaintableInterface = value }
  healthBar { _healthBar }
  healthBar=(value) { _healthBar = value }
  pathsHashtable { _pathsHashtable }
  pathsHashtable=(value) { _pathsHashtable = value }
  local { _local }
  local=(value) { _local = value }
  timeDelayHelper { _timeDelayHelper }
  timeDelayHelper=(value) { _timeDelayHelper = value }

  initFields_BuildingLayer() {
    _buildingLevelCost = 0
    _productivity = 0
    _efficiency = 0
    _efficiencyPerLevel = 0
    _trackingEvent = null
    _damageFloaters = null
    _damageFloatersPaintableInterface = null
    _healthBar = null
    _pathsHashtable = null
    _local = false
    _timeDelayHelper = null
        _buildingLevelCost = 0
        _productivity = 0
        
        
        
        
        
        
        
        _local = false
        _timeDelayHelper = TimeDelayHelper.new(3000)
  }
    

    static createSimulated() {
        var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return BuildingLayer.new([RemoteInfo.REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0])
    }
    

    construct new(jargs) {
    var remoteInfo = jargs[0]
    var buildingPropertiesFactory = jargs[1]
    var advancedRTSProperties = jargs[2]
    var groupInterface = jargs[3]
    var rootName = jargs[4]
    var name = jargs[5]
    var healthInterface = jargs[6]
    var rtsFormInput = jargs[7]
    var animationInterfaceFactoryInterface = jargs[8]
    var emptyAnimationInterfaceFactoryInterface = jargs[9]
    var baseAnimationInterfaceFactoryInterface = jargs[10]
    var buildAnimationInterfaceFactoryInterface = jargs[11]
    var verticleBuildAnimationInterfaceFactoryInterface = jargs[12]
    var proceduralAnimationInterfaceFactoryInterface = jargs[13]
    var rectangle = jargs[14]
    var x = jargs[15]
    var y = jargs[16]
        super([remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.new()])
        initFields_BuildingLayer()
        this.setCollidableInferface(CollidableRTSBehavior.new(true))
        this.getWaypointBehavior().setWaypoint(Waypoint.new(this, SelectSound.getInstance()))
        _damageFloaters = buildingPropertiesFactory.getDamageFloaters(this)
        _damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface
        _healthBar = buildingPropertiesFactory.getHealthBar(this)
        _pathsHashtable = buildingPropertiesFactory.getHashtable()
        this.setMaxLevel(30)
        this.setProductivity(1)
        this.setEfficiency(this.calculateEfficiency())
        _efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this)
        _efficiency = _efficiencyPerLevel
        this.generateMoveOutOfBuildAreaPaths()
        _trackingEvent = buildingPropertiesFactory.getTrackingEvent(this)
    }
    

    initVisibility(rtsPlayerLayerInterface) {
        var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
        if (advancedRTSPlayerLayerInterface.isLocalPlayer()) {
            _local = true
            this.addVisibility()
        } else {
            _local = false
        }
        super.initVisibility(rtsPlayerLayerInterface)
    }
    

    construct_(rtsPlayerLayerInterface) {
        super.construct_(rtsPlayerLayerInterface)
        TrackingEventHandler.getInstance().addListenerInterface(this)
    }
    

    onMovement(trackingEvent) {
        var jerror0 = Fiber.new {
            var layerInterface = trackingEvent.getLayerInterface()
            if ((layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])) {
                layerInterface.onMovementFound(_trackingEvent)
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e)
        }
    }
    

    processBuiltTick(allBinaryLayerManager) {
        if (this.getHealthInterface().isDamaged()) {
            this.setAnimationInterface(this.destroyAnimationInterface)
        }
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                var currentFrame = this.destroyAnimationInterface.getFrame()
                var size = (this.destroyAnimationInterface.getSize() - 1)
                if (((currentFrame == size) && !_timeDelayHelper.isTimeTNT())) {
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
                _timeDelayHelper.setStartTimeTNT()
                this.setReadyForExplosion(true)
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager)
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame()
    }
    

    calculateEfficiency() {
        return _efficiencyPerLevel
    }
    

    getCost() {
        var total = RTSLayerUtil.getInstance().getCostExponential(((this.getLevel() * this.getBuildingLevelCost())))
        return JR.i32(total)
    }
    

    getDowngradeCost() {
        var downgradeCost = RTSLayerUtil.getInstance().getCostExponential(((((this.getLevel() - 1)) * this.getBuildingLevelCost())))
        this.logUtil.putF("Cost: " + JR.str(downgradeCost), this, "getDowngradeCost")
        return JR.idiv(JR.i32(JR.i32(downgradeCost) * 9), 10)
    }
    

    getUpgradeCost() {
        var upgradeCost = RTSLayerUtil.getInstance().getCostExponential(((((this.getLevel() + 1)) * this.getBuildingLevelCost())))
        return JR.i32(upgradeCost)
    }
    

    downgrade() {
        super.downgrade()
        this.setProductivity(JR.i32(this.getProductivity() - 1))
        this.setEfficiency(JR.i32(this.getEfficiency() - this.calculateEfficiency()))
        this.getHealthInterface().setMaxHealth((this.getHealthInterface().getMaxHealth() - ((((this.getLevel() + 1)) * 100))))
    }
    

    upgrade() {
        super.upgrade()
        this.setProductivity(JR.i32(this.getProductivity() + 1))
        this.setEfficiency(JR.i32(this.getEfficiency() + this.calculateEfficiency()))
        this.getHealthInterface().setMaxHealth((this.getHealthInterface().getMaxHealth() + ((this.getLevel() * 100))))
    }
    

    getBuildingLevelCost() {
        return _buildingLevelCost
    }
    

    setBuildingLevelCost(buildingLevelCost) {
        _buildingLevelCost = buildingLevelCost
    }
    

    getProductivity() {
        return _productivity
    }
    

    setProductivity(productivity) {
        _productivity = productivity
    }
    

    getEfficiency() {
        return _efficiency
    }
    

    setEfficiency(efficiency) {
        _efficiency = efficiency
    }
    

    generateMoveOutOfBuildAreaPaths() {
        var occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        var surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
        var NO_DIRECTION = DirectionFactory.getInstance().NO_DIRECTION
        var geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
        var pathsList = null
        var occupyGeographicMapCellPosition = null
        var surroundGeographicMapCellPosition = null
        var list = null
        if (true) {
            var index2 = JR.i32(occupyList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 - 1)
                }
                jfirst = false
                if (!((index2 >= 0))) break
            pathsList = BasicArrayListD.new()
            occupyGeographicMapCellPosition = occupyList.get(index2)
            if (true) {
                var index = JR.i32(surroundList.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                surroundGeographicMapCellPosition = surroundList.get(index)
                if ((geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) != NO_DIRECTION)) {
                    list = BasicArrayListS.new(1)
                    list.add(surroundGeographicMapCellPosition)
                    pathsList.add(list)
                }
                }
            }
            _pathsHashtable.put(occupyGeographicMapCellPosition, pathsList)
            }
        }
    }
    

    getMoveOutOfBuildAreaPath(geographicMapCellPosition) {
        var pathsList = _pathsHashtable.get(geographicMapCellPosition)
        return pathsList
    }
    

    getEndGeographicMapCellPositionList() {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
    }
    

    shouldHandleStartSameAsEnd() {
        return false
    }
    

    paint(graphics) {
        if (this.isVisible()) {
            super.paint(graphics)
            _damageFloatersPaintableInterface.paint(graphics)
            _healthBar.paint(graphics)
        }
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
    

    addVisibility() {
        var geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase
        var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(occupyList)
        var surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(surroundList)
    }
    

    removeVisibility() {
        var occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(occupyList)
        var surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(surroundList)
    }
    

    setDestroyed(destroyed) {
        super.setDestroyed(destroyed)
        if (this.isDestroyed()) {
            DropCellPositionHistory.getInstance().removeAll(this)
            TrackingEventHandler.getInstance().removeListener(this)
            if (_local) {
                this.removeVisibility()
            }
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
    

    createHudPaintable() {
        var buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        buildingInfoHudPaintable.setRtsLayer(this)
        return buildingInfoHudPaintable
    }
    

    getHudPaintable() {
        var buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
        return buildingInfoHudPaintable
    }
    

    getType() {
        return BuildingLayer.getStaticType()
    }
    

    static getStaticType() {
        return 2
    }
    

    getRotationAnimationInterface() {
        return super.getRotationAnimationInterface()
    }
    

    setFrame(index) {
        super.setFrame(index)
    }
}

import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/ag/weapon/media/audio/ExplosionBasicSound" for ExplosionBasicSound
import "../../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../../org/allbinary/game/input/form/VisibleCellPositionsSingleton" for VisibleCellPositionsSingleton
import "../../../../../org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface" for AdvancedRTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/AdvancedRTSProperties" for AdvancedRTSProperties
import "../../../../../org/allbinary/game/layer/CollidableRTSBehavior" for CollidableRTSBehavior
import "../../../../../org/allbinary/game/layer/RTSLayerUtil" for RTSLayerUtil
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/SelectionHudPaintable" for SelectionHudPaintable
import "../../../../../org/allbinary/game/layer/waypoint/Waypoint" for Waypoint
import "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/RotationAnimationInterfaceCompositeInterface" for RotationAnimationInterfaceCompositeInterface
import "../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../../org/allbinary/game/combat/damage/DamageFloaters" for DamageFloaters
import "../../../../../org/allbinary/game/health/Health" for Health
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface" for TrackingEventListenerInterface
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../../org/allbinary/media/audio/SelectSound" for SelectSound
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" for GeographicMapDirectionUtil
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation
import "./SimulatedBuildingPropertiesFactory" for SimulatedBuildingPropertiesFactory
import "./BuildingPropertiesFactory" for BuildingPropertiesFactory
import "./BuildingInfoHudPaintable" for BuildingInfoHudPaintable

