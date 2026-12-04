/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BuildingRTSFormInput" for BuildingRTSFormInput

class BuildingAdvancedRTSFormInput is BuildingRTSFormInput {
  atLeastOneHouseGameNotificationEvent { _atLeastOneHouseGameNotificationEvent }
  atLeastOneHouseGameNotificationEvent=(value) { _atLeastOneHouseGameNotificationEvent = value }
  BUILD_BUILDING_RTS_LAYER_EVENT { _BUILD_BUILDING_RTS_LAYER_EVENT }
  BUILD_BUILDING_RTS_LAYER_EVENT=(value) { _BUILD_BUILDING_RTS_LAYER_EVENT = value }

  initFields_BuildingAdvancedRTSFormInput() {
    _atLeastOneHouseGameNotificationEvent = null
    _BUILD_BUILDING_RTS_LAYER_EVENT = null
        
        _BUILD_BUILDING_RTS_LAYER_EVENT = RTSLayerEvent.new(NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  }
    

    construct new(groupInterface, isUnitProducer) {
        super(groupInterface, isUnitProducer)
        initFields_BuildingAdvancedRTSFormInput()
        var basicColorFactory = BasicColorFactory.getInstance()
        _atLeastOneHouseGameNotificationEvent = GameNotificationEvent.new(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    isPositionBlocked() {
        if ((DropCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || WaypointCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()))) {
            return true
        } else {
            return false
        }
    }
    

    isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface) {
        var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
        var advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers()
        var totalHouses = advancedPlayerOwnedRTSLayers.getHouseList().size()
        if (((totalHouses < 1) && (layerInterface.getName().indexOf(" House") < 0))) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_atLeastOneHouseGameNotificationEvent)
            }
            return false
        }
        return super.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)
    }
    

    add(rtsPlayerLayerInterface, layerManager, layerInterface) {
        _BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface)
        BuildingEventHandler.getInstance().fireEvent(_BUILD_BUILDING_RTS_LAYER_EVENT)
        if ((rtsPlayerLayerInterface).isLocalPlayer()) {
            LocalPlayerBuildingEventHandler.getInstance().fireEvent(_BUILD_BUILDING_RTS_LAYER_EVENT)
        }
        super.add(rtsPlayerLayerInterface, layerManager, layerInterface)
    }
}

import "../../../../../org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers" for AdvancedPlayerOwnedRTSLayers
import "../../../../../org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface" for AdvancedRTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventHandler" for BuildingEventHandler
import "../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler" for LocalPlayerBuildingEventHandler
import "../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory" for WaypointCellPositionHistory
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory

