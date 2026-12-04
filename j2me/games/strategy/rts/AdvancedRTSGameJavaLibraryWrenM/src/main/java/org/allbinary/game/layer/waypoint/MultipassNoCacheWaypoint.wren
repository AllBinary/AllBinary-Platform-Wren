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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./WaypointBase" for WaypointBase

class MultipassNoCacheWaypoint is WaypointBase {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  ownerLayer { _ownerLayer }
  ownerLayer=(value) { _ownerLayer = value }

  initFields_MultipassNoCacheWaypoint() {
    _logUtil = null
    _ownerLayer = null
        _logUtil = LogUtil.getInstance()
        
  }
    

    construct new(ownerLayer, sound) {
        super(sound)
        initFields_MultipassNoCacheWaypoint()
        _ownerLayer = ownerLayer
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
    }
    

    releaseCachedPaths() {
    }
    

    getPathFindingInfo(geographicMapCellPosition) {
        var startGeographicMapCellPosition = geographicMapCellPosition
        var endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        if ((endGeographicMapCellPosition == null)) {
            return PathFindingInfo.NULL_PATH_FINDING_INFO
        }
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (_ownerLayer.shouldHandleStartSameAsEnd()) {
                return PathFindingInfo.NULL_PATH_FINDING_INFO
            } else {
                Fiber.abort(JR.exception("Exception", "Start should not be End: " + JR.str(endGeographicMapCellPosition)))
            }
        }
        var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var raceTrackGeographicMap = geographicMapInterface
        var raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory()
        var customMapGenerator = raceTrackGeographicMap.getCustomMapGenerator()
        customMapGenerator.copyMapIntoCustomMap()
        var customMapArray = customMapGenerator.getCustomMapArray()
        customMapArray[startGeographicMapCellPosition.getRow()][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType()
        customMapArray[endGeographicMapCellPosition.getRow()][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType()
        var pathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray)
        return pathFindingInfo
    }
    

    getPathsList(geographicMapCellPosition, pathFindingInfo, multipassState) {
        var jerror0 = Fiber.new {
            if ((pathFindingInfo == null)) {
                _logUtil.putF("pathFindingInfo: " + JR.str(pathFindingInfo), this, "getPathsList")
                return BasicArrayListUtil.getInstance().getImmutableInstance()
            }
            var geographicMapCompositeInterface = this.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            var list = PathGenerator.getInstance().createN(geographicMapInterface, pathFindingInfo, 2, multipassState)
            if (((list != null) && (list != BasicArrayListUtil.getInstance().getImmutableInstance()))) {
                if ((list.size() < 1)) {
                    Fiber.abort(JR.exception("Exception", "Path may have been cleared by clearing caching"))
                }
                return list
            }
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "getPathsList", e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }
    }
    

    getEndGeographicMapCellPosition(startGeographicMapCellPosition) {
        var endList = _ownerLayer.getEndGeographicMapCellPositionList()
        var endGeographicMapCellPosition = BasicArrayListUtil.getInstance().getRandom(endList)
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (true) {
                var index = JR.i32(endList.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                endGeographicMapCellPosition = endList.get(index)
                if ((startGeographicMapCellPosition != endGeographicMapCellPosition)) {
                    break
                }
                }
            }
        }
        return endGeographicMapCellPosition
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onBuildingEvent(event) {
    }
    

    reset() {
        this.getConnectedWaypointList().clear()
    }
    

    visit(unitLayer) {
        if ((unitLayer.getGroupInterface()[0] != _ownerLayer.getGroupInterface()[0])) {
            return
        }
        var size = this.getConnectedWaypointList().size()
        if ((size > 0)) {
            var unitWaypointBehavior = unitLayer.getWaypointBehavior()
            while ((this.getConnectedWaypointList().size() > 0)) {
                var rtsLayer = this.getConnectedWaypointList().get(0)
                if (rtsLayer.isDestroyed()) {
                    this.getConnectedWaypointList().remove(rtsLayer)
                } else {
                    unitLayer.handleCost(_ownerLayer)
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer)
                    break
                }
            }
        }
    }
}

import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface" for BuildingEventListenerInterface
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointBehavior" for UnitWaypointBehavior
import "../../../../../org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory" for PathFindingInfoFactory
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/audio/Sound" for Sound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator" for CustomMapGenerator
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap" for RaceTrackGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/MultipassState" for MultipassState
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator" for PathGenerator
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil

