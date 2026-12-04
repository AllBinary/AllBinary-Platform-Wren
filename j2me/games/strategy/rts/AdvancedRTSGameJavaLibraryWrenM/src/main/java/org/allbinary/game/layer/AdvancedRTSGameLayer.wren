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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./RTSLayer" for RTSLayer

class AdvancedRTSGameLayer is RTSLayer {
  shakeListener { _shakeListener }
  shakeListener=(value) { _shakeListener = value }
  vibration { _vibration }
  vibration=(value) { _vibration = value }
  duration { _duration }
  duration=(value) { _duration = value }
  parentLayer { _parentLayer }
  parentLayer=(value) { _parentLayer = value }
  waypointBehaviorBase { _waypointBehaviorBase }
  waypointBehaviorBase=(value) { _waypointBehaviorBase = value }

  initFields_AdvancedRTSGameLayer() {
    _shakeListener = null
    _vibration = null
    _duration = 0
    _parentLayer = null
    _waypointBehaviorBase = null
        
        
        
        _parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
        _waypointBehaviorBase = NullTickable.getInstance()
  }
    

    static createSimulated() {
        var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return AdvancedRTSGameLayer.new([RemoteInfo.REMOTE_INFO, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition.new()])
    }
    

    construct new(jargs) {
    var remoteInfo = jargs[0]
    var parentLayer = jargs[1]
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
    var viewPosition = jargs[17]
        super(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        initFields_AdvancedRTSGameLayer()
        this.setVisible(false)
        this.setWaypointBehavior(WaypointBehaviorBase.new())
        _shakeListener = advancedRTSProperties.shakeListener
        _vibration = advancedRTSProperties.vibration
        _duration = advancedRTSProperties.duration
        this.setParentLayer(parentLayer)
    }
    

    updateWaypointBehavior(geographicMapInterface) {
        super.updateWaypointBehavior(geographicMapInterface)
        this.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP)
    }
    

    initVisibility(rtsPlayerLayerInterface) {
        var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
        if ((advancedRTSPlayerLayerInterface.isLocalPlayer() || (advancedRTSPlayerLayerInterface.getGameType() == GameTypeFactory.getInstance().BOT))) {
            this.setVisible(true)
        } else {
            this.setVisible(false)
        }
    }
    

    construct_(rtsPlayerLayerInterface) {
        super.construct_(rtsPlayerLayerInterface)
        this.initVisibility(rtsPlayerLayerInterface)
        BuildingEventHandler.getInstance().addListenerInterface(this.getWaypointBehavior().getWaypoint())
    }
    

    setDestroyed(destroyed) {
        super.setDestroyed(destroyed)
        if (this.isDestroyed()) {
            BuildingEventHandler.getInstance().removeListener(this.getWaypointBehavior().getWaypoint())
            BuildingEventHandler.getInstance().removeListener(this)
            DestroyedEventHandler.getInstance().addListener(this)
            RTSLayerUtil.getInstance().destroyAndClear(this.getWaypointBehavior().getOwnedWaypointList())
        }
    }
    

    getParentLayer() {
        return _parentLayer
    }
    

    setParentLayer(parentLayer) {
        _parentLayer = parentLayer
    }
    

    getWaypointBehavior() {
        return _waypointBehaviorBase
    }
    

    setWaypointBehavior(unitWaypointHelper) {
        _waypointBehaviorBase = unitWaypointHelper
    }
    

    getWaypointLogHelper() {
        return this.waypointLogHelperP
    }
    

    getWaypoint2LogHelper() {
        return this.waypoint2LogHelperP
    }
    

    getWaypointRunnableLogHelper() {
        return this.waypointRunnableLogHelperP
    }
    

    shouldAddWaypointFromBuilding() {
        if ((_parentLayer != NullPathFindingLayer.NULL_PATH_FINDING_LAYER)) {
            var parentAdvancedRTSGameLayer = _parentLayer
            if ((parentAdvancedRTSGameLayer.getType() != 1)) {
                return true
            }
        }
        return false
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        if ((this.getType() != 1)) {
            return true
        }
        return false
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        var geographicMapCellPosition = this.getCurrentGeographicMapCellPosition()
        var buildingDirection = GeographicMapDirectionUtil.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition)
        var angleInfo = this.getRotationAnimationInterface().getAngleInfoP()
        var angle = FrameUtil.getInstance().adjustAngleToFrameAngle((angleInfo.getAngle() + 90))
        var gameKeyEventFactory = GameKeyEventFactory.getInstance()
        if ((buildingDirection == DirectionFactory.getInstance().UP)) {
            this.rtsLayer2LogHelper.buildingAbove(this)
            if (((angle > 180) && (angle < 360))) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if ((angle <= 190)) {
                    return true
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if ((angle >= 170)) {
                    return true
                }
            }
        } else if ((buildingDirection == DirectionFactory.getInstance().DOWN)) {
            this.rtsLayer2LogHelper.buildingDown(this)
            if (((angle > 180) && (angle < 360))) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if ((angle > 315)) {
                    return true
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if ((angle < 45)) {
                    return true
                }
            }
        } else if ((buildingDirection == DirectionFactory.getInstance().LEFT)) {
            this.rtsLayer2LogHelper.buildingLeft()
            if (((angle > 90) && (angle < 270))) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if ((angle < 135)) {
                    return true
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if ((angle > 45)) {
                    return true
                }
            }
        } else if ((buildingDirection == DirectionFactory.getInstance().RIGHT)) {
            this.rtsLayer2LogHelper.buildingRight()
            if (((angle > 90) && (angle < 270))) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if ((angle > 225)) {
                    return true
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if (((angle < 315) && (angle > 180))) {
                    return true
                }
            }
        } else {
            return true
        }
        return false
    }
    

    getSurroundingGeographicMapCellPositionList() {
        var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
    }
    

    setSelected(selected) {
        super.setSelected(selected)
        if (this.debug) {
            if (selected) {
                this.waypointLogHelperP = WaypointSelectedLogHelper.getInstance()
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance()
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance()
            } else {
                this.waypointLogHelperP = WaypointLogHelper.getInstance()
                this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()
            }
        }
    }
    

    onDestroyed(destroyedEvent) {
        var jerror0 = Fiber.new {
            var layerInterface = destroyedEvent.getLayerInterface()
            if ((layerInterface == this)) {
                DestroyedEventHandler.getInstance().removeListener(this)
                var waypoint = this.getWaypointBehavior().getWaypoint()
                waypoint.reset()
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDestroyed", e)
        }
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../org/allbinary/animation/transition/shake/ShakeAnimationListener" for ShakeAnimationListener
import "../../../../org/allbinary/direction/Direction" for Direction
import "../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../../org/allbinary/game/combat/destroy/event/DestroyedEvent" for DestroyedEvent
import "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler" for DestroyedEventHandler
import "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface" for DestroyedEventListenerInterface
import "../../../../org/allbinary/game/health/Health" for Health
import "../../../../org/allbinary/game/identification/Group" for Group
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/game/input/event/GameKeyEventFactory" for GameKeyEventFactory
import "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/game/layer/building/event/BuildingEventHandler" for BuildingEventHandler
import "../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper" for Waypoint2LogHelper
import "../../../../org/allbinary/game/layer/waypoint/Waypoint2SelectedLogHelper" for Waypoint2SelectedLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointBase" for WaypointBase
import "../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper" for WaypointLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper" for WaypointRunnableLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableSelectedLogHelper" for WaypointRunnableSelectedLogHelper
import "../../../../org/allbinary/game/layer/waypoint/WaypointSelectedLogHelper" for WaypointSelectedLogHelper
import "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../org/allbinary/game/tick/NullTickable" for NullTickable
import "../../../../org/allbinary/game/tick/TickableInterface" for TickableInterface
import "../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../org/allbinary/math/FrameUtil" for FrameUtil
import "../../../../org/allbinary/media/AllBinaryVibrationME" for AllBinaryVibrationME
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" for GeographicMapDirectionUtil
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "./NullPathFindingLayer" for NullPathFindingLayer
import "./AdvancedRTSProperties" for AdvancedRTSProperties
import "./PathFindingLayerInterface" for PathFindingLayerInterface
import "./WaypointBehaviorBase" for WaypointBehaviorBase
import "./AdvancedRTSPlayerLayerInterface" for AdvancedRTSPlayerLayerInterface
import "./RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "./RTSLayerUtil" for RTSLayerUtil

