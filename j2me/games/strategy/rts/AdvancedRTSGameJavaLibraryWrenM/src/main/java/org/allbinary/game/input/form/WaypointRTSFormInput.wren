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
import "./RTSFormInput" for RTSFormInput

class WaypointRTSFormInput is RTSFormInput {
  WAYPOINT_EVENT { _WAYPOINT_EVENT }
  WAYPOINT_EVENT=(value) { _WAYPOINT_EVENT = value }
  dragToSpotGameNotificationEvent { _dragToSpotGameNotificationEvent }
  dragToSpotGameNotificationEvent=(value) { _dragToSpotGameNotificationEvent = value }
  spotTakenGameNotificationEvent { _spotTakenGameNotificationEvent }
  spotTakenGameNotificationEvent=(value) { _spotTakenGameNotificationEvent = value }
  buildingCollisionGameNotificationEvent { _buildingCollisionGameNotificationEvent }
  buildingCollisionGameNotificationEvent=(value) { _buildingCollisionGameNotificationEvent = value }
  roadCollisionGameNotificationEvent { _roadCollisionGameNotificationEvent }
  roadCollisionGameNotificationEvent=(value) { _roadCollisionGameNotificationEvent = value }
  newWaypointGameNotificationEvent { _newWaypointGameNotificationEvent }
  newWaypointGameNotificationEvent=(value) { _newWaypointGameNotificationEvent = value }
  noMoneyGameNotificationEvent { _noMoneyGameNotificationEvent }
  noMoneyGameNotificationEvent=(value) { _noMoneyGameNotificationEvent = value }
  isPrimaryWaypointCreator { _isPrimaryWaypointCreator }
  isPrimaryWaypointCreator=(value) { _isPrimaryWaypointCreator = value }
  stickyAssociatedRtsLayer { _stickyAssociatedRtsLayer }
  stickyAssociatedRtsLayer=(value) { _stickyAssociatedRtsLayer = value }

  initFields_WaypointRTSFormInput() {
    _WAYPOINT_EVENT = null
    _dragToSpotGameNotificationEvent = null
    _spotTakenGameNotificationEvent = null
    _buildingCollisionGameNotificationEvent = null
    _roadCollisionGameNotificationEvent = null
    _newWaypointGameNotificationEvent = null
    _noMoneyGameNotificationEvent = null
    _isPrimaryWaypointCreator = false
    _stickyAssociatedRtsLayer = null
        _WAYPOINT_EVENT = RTSLayerEvent.new(NullRTSLayer.NULL_RTS_LAYER)
        
        
        
        
        
        
        
        _stickyAssociatedRtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  }
    

    construct new(groupInterface, isPrimaryWaypointCreator) {
        super(groupInterface)
        initFields_WaypointRTSFormInput()
        _isPrimaryWaypointCreator = isPrimaryWaypointCreator
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var basicColorFactory = BasicColorFactory.getInstance()
        _dragToSpotGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _spotTakenGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _buildingCollisionGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _roadCollisionGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _newWaypointGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _noMoneyGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        super.process(layerManager)
        if ((this.isStickyItemSelected() || (associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()))) {
            if ((this.isStickyItemSelected() && (associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()))) {
                var geographicMapCompositeInterface = layerManager
                var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                var x = (point.getX() + allBinaryTiledLayer.getXP())
                var y = (point.getY() + allBinaryTiledLayer.getYP())
                var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
            } else {
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_dragToSpotGameNotificationEvent)
                }
            }
        } else {
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_spotTakenGameNotificationEvent)
            }
        }
    }
    

    processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition) {
        var itemIndex = this.getSelectedStickyItemIndex()
        if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition)
        } else {
            var cellPoint = geographicMapCellPosition.getPoint()
            var rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex]
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP())
            var geographicMapCompositeInterface = rtsLayer.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        }
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, this.newUnconstructedRTSLayerInterfaceArray[itemIndex], itemIndex)
    }
    

    processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        this.logUtil.putF("Set Sticking Item: " + JR.str(item), this, "processSticky")
        this.setSelectedStickyItem(item)
        this.setSelectedStickyItemIndex(index)
        this.setStickyItemSelected(true)
        _stickyAssociatedRtsLayer = associatedRtsLayer
        this.getHashtable().put(Layer.ID, associatedRtsLayer)
    }
    

    attemptBuild(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        this.logUtil.putF("Layer: " + JR.str(layerInterface), this, "attemptBuild")
        if ((layerInterface == null)) {
            this.logUtil.put("Layer was null", this, "attemptBuild", JR.exception("Exception", ""))
            return false
        }
        var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        var list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if ((DropCellPositionHistory.getInstance().anyCellPositionWithDrop(list) || WaypointCellPositionHistory.getInstance().anyCellPositionWithDrop(list))) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_buildingCollisionGameNotificationEvent)
            }
            return false
        }
        var geographicMapCompositeInterface = layerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
        var geographicMapCellType = null
        if (true) {
            var index = list.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            geographicMapCellType = geographicMapInterface.getCellTypeAt(list.get(index))
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_roadCollisionGameNotificationEvent)
                }
                return false
            }
            }
        }
        var cost = layerInterface.getCost()
        var capital = rtsPlayerLayerInterface.getCapital()
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(JR.i32(capital.getTotalMoney()))
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild")
        if ((cost <= capital.getTotalMoney())) {
            layerInterface.construct_(rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance()
            capital.removeMoney(cost)
            WaypointCellPositionHistory.getInstance().addList(list, layerInterface)
            var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP())
            var waypointLayer = layerInterface
            this.addWayPoint(waypointLayer)
            var rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput()
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition)
            var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface)
            layerManager.append(layerInterface)
            var waypointAvancedRTSGameLayer = waypointLayer
            rtsPlayerLayerInterface.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_newWaypointGameNotificationEvent)
            }
            return true
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_noMoneyGameNotificationEvent)
            }
            return false
        }
    }
    

    addWayPoint(layerInterface) {
        var stickyAssociatedAdvandedRtsLayer = _stickyAssociatedRtsLayer
        var list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList()
        RTSLayerUtil.getInstance().destroyAndClear(list)
        list.add(layerInterface)
        if (_isPrimaryWaypointCreator) {
            PrimaryWaypointHelper.getInstance().setWaypointLayer(layerInterface)
        }
        _WAYPOINT_EVENT.setRtsLayer(layerInterface)
        WaypointEventHandlerFactory.getInstance(layerInterface.getGroupInterface()[0]).fireEvent(_WAYPOINT_EVENT)
    }
}

import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/game/input/RTSPlayerGameInput" for RTSPlayerGameInput
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface" for AdvancedRTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/RTSLayerUtil" for RTSLayerUtil
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory" for WaypointCellPositionHistory
import "../../../../../org/allbinary/game/layer/waypoint/WaypointLayer" for WaypointLayer
import "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory" for WaypointEventHandlerFactory
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/layer/GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/NullRTSLayer" for NullRTSLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory" for RaceTrackGeographicMapCellTypeFactory
import "./PrimaryWaypointHelper" for PrimaryWaypointHelper

