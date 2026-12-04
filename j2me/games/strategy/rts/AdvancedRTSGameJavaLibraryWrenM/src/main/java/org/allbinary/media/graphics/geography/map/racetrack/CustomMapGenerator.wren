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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./CustomMapGeneratorBase" for CustomMapGeneratorBase

class CustomMapGenerator is CustomMapGeneratorBase {
  customMapArray { _customMapArray }
  customMapArray=(value) { _customMapArray = value }
  raceTrackGeographicMap { _raceTrackGeographicMap }
  raceTrackGeographicMap=(value) { _raceTrackGeographicMap = value }
  geographicMapCellTypeFactory { _geographicMapCellTypeFactory }
  geographicMapCellTypeFactory=(value) { _geographicMapCellTypeFactory = value }
  dropCellPositionHistory { _dropCellPositionHistory }
  dropCellPositionHistory=(value) { _dropCellPositionHistory = value }

  initFields_CustomMapGenerator() {
    _customMapArray = null
    _raceTrackGeographicMap = null
    _geographicMapCellTypeFactory = null
    _dropCellPositionHistory = null
        
        
        
        _dropCellPositionHistory = DropCellPositionHistory.getInstance()
  }
    

    construct new(raceTrackGeographicMap) {
    super()
    initFields_CustomMapGenerator()
        _raceTrackGeographicMap = raceTrackGeographicMap
        _geographicMapCellTypeFactory = _raceTrackGeographicMap.getGeographicMapCellTypeFactory()
        var mapArray = raceTrackGeographicMap.getRaceTrackData().getMapArray()
        var size2 = mapArray[0].count
        _customMapArray = JR.listOf(mapArray.count, Fn.new { List.filled(size2, 0) })
        if (((mapArray.count != _customMapArray.count) || (mapArray[0].count != _customMapArray[0].count))) {
            Fiber.abort(JR.exception("Exception", "Array Incorrect"))
        }
    }
    

    copyMapIntoCustomMap() {
        var mapArray = _raceTrackGeographicMap.getRaceTrackData().getMapArray()
        var startIndex2 = JR.i32(mapArray[0].count - 1)
        if (true) {
            var index = JR.i32(mapArray.count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            if (true) {
                var index2 = startIndex2
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 - 1)
                    }
                    jfirst = false
                    if (!((index2 >= 0))) break
                _customMapArray[index][index2] = this.getCustomType(index2, index, mapArray[index][index2])
                }
            }
            }
        }
    }
    

    getCustomType(column, row, currentType) {
        var emptyType = _geographicMapCellTypeFactory.getEmptyType()
        var geographicMapCellPositionFactory = _raceTrackGeographicMap.getGeographicMapCellPositionFactory()
        var cellPosition = geographicMapCellPositionFactory.getAt(column, row)
        if (_dropCellPositionHistory.isCellPositionWithDrop(cellPosition)) {
            var layer = _dropCellPositionHistory.getLayerInterface(cellPosition)
            if ((layer == AllBinaryLayer.NULL_ALLBINARY_LAYER)) {
                return emptyType
            }
            var rtsLayer = layer
            if (!((rtsLayer.getType() == WaypointLayer.getStaticType()))) {
                return emptyType
            }
        }
        return currentType
    }
    

    getCustomMapArray() {
        return _customMapArray
    }
}

import "../../../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer" for WaypointLayer
import "../../../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "./RaceTrackGeographicMap" for RaceTrackGeographicMap

