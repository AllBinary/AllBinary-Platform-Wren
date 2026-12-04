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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./WaypointBase" for WaypointBase

class Waypoint is WaypointBase {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  basicArrayListUtil { _basicArrayListUtil }
  basicArrayListUtil=(value) { _basicArrayListUtil = value }
  ownerLayer { _ownerLayer }
  ownerLayer=(value) { _ownerLayer = value }
  endList { _endList }
  endList=(value) { _endList = value }
  paths { _paths }
  paths=(value) { _paths = value }

  initFields_Waypoint() {
    _logUtil = null
    _basicArrayListUtil = null
    _ownerLayer = null
    _endList = null
    _paths = null
        _logUtil = LogUtil.getInstance()
        _basicArrayListUtil = BasicArrayListUtil.getInstance()
        
        _endList = _basicArrayListUtil.getImmutableInstance()
        _paths = _basicArrayListUtil.NULL_ARRAY_OF_ARRAY
  }
    

    construct new(ownerLayer, sound) {
        super(sound)
        initFields_Waypoint()
        _ownerLayer = ownerLayer
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        if ((_paths != _basicArrayListUtil.NULL_ARRAY_OF_ARRAY)) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
        _endList = _ownerLayer.getEndGeographicMapCellPositionList()
        _paths = JR.listOf(tiledLayer.getColumns(), Fn.new { List.filled(tiledLayer.getRows(), null) })
        this.clearPaths()
    }
    

    releaseCachedPaths() {
        if (true) {
            var columnIndex = _paths.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
columnIndex = JR.i32(columnIndex - 1)
return columnIndex
}.call() >= 0))) break
            if (true) {
                var rowIndex = _paths.count
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
rowIndex = JR.i32(rowIndex - 1)
return rowIndex
}.call() >= 0))) break
                var pathsList = _paths[columnIndex][rowIndex]
                if ((pathsList != _basicArrayListUtil.getImmutableInstance())) {
                    BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList)
                }
                }
            }
            }
        }
    }
    

    getPathsListFromCacheOnly(geographicMapCellPosition) {
        return _paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]
    }
    

    getPathsListRunnable(geographicMapCellPosition) {
        var pathsList = _paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]
        if ((pathsList == _basicArrayListUtil.getImmutableInstance())) {
            pathsList = this.createPaths(geographicMapCellPosition)
            _paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList
        }
        return pathsList
    }
    

    getEndGeographicMapCellPosition(startGeographicMapCellPosition) {
        var endGeographicMapCellPosition = _basicArrayListUtil.getRandom(_endList)
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (true) {
                var index = JR.i32(_endList.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                endGeographicMapCellPosition = _endList.get(index)
                if ((startGeographicMapCellPosition != endGeographicMapCellPosition)) {
                    break
                }
                }
            }
        }
        return endGeographicMapCellPosition
    }
    

    createPaths(startGeographicMapCellPosition) {
        if ((_endList.size() == 0)) {
            return _basicArrayListUtil.getImmutableInstance()
        }
        var endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        if ((endGeographicMapCellPosition == null)) {
            return _basicArrayListUtil.getImmutableInstance()
        }
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (_ownerLayer.shouldHandleStartSameAsEnd()) {
                return _basicArrayListUtil.getImmutableInstance()
            } else {
                Fiber.abort(JR.exception("Exception", "Start should not be End: " + JR.str(_endList.size())))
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
        var list = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2)
        if ((list.size() < 1)) {
            Fiber.abort(JR.exception("Exception", "Path may have been cleared by clearing caching"))
        }
        return list
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onBuildingEvent(event) {
        this.clearPaths()
    }
    

    clearPaths() {
        if (true) {
            var columnIndex = _paths.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
columnIndex = JR.i32(columnIndex - 1)
return columnIndex
}.call() >= 0))) break
            if (true) {
                var rowIndex = _paths.count
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
rowIndex = JR.i32(rowIndex - 1)
return rowIndex
}.call() >= 0))) break
                _paths[columnIndex][rowIndex] = _basicArrayListUtil.getImmutableInstance()
                }
            }
            }
        }
    }
    

    reset() {
        this.getConnectedWaypointList().clear()
        this.releaseCachedPaths()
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
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface" for BuildingEventListenerInterface
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointBehavior" for UnitWaypointBehavior
import "../../../../../org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory" for PathFindingInfoFactory
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/audio/Sound" for Sound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator" for CustomMapGenerator
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap" for RaceTrackGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory" for BasicGeographicMapExtractedPathsCacheFactory
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator" for PathGenerator
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil

