/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

import "../../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./RaceTrackDropCellPositionGenerator" for RaceTrackDropCellPositionGenerator

class RaceTrackAdjacentDropCellPositionGenerator is RaceTrackDropCellPositionGenerator {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = RaceTrackAdjacentDropCellPositionGenerator.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }
  layerCoveringCellPositionsUtil { _layerCoveringCellPositionsUtil }
  layerCoveringCellPositionsUtil=(value) { _layerCoveringCellPositionsUtil = value }
  groupCommonFactory { _groupCommonFactory }
  groupCommonFactory=(value) { _groupCommonFactory = value }
  surroundingCellPositions { _surroundingCellPositions }
  surroundingCellPositions=(value) { _surroundingCellPositions = value }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }
  geographicMapDirectionUtil { _geographicMapDirectionUtil }
  geographicMapDirectionUtil=(value) { _geographicMapDirectionUtil = value }

  initFields_RaceTrackAdjacentDropCellPositionGenerator() {
    _layerCoveringCellPositionsUtil = null
    _groupCommonFactory = null
    _surroundingCellPositions = null
    _hashtable = null
    _geographicMapDirectionUtil = null
        _layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance()
        _groupCommonFactory = GroupCommonFactory.getInstance()
        _surroundingCellPositions = List.filled(4, null)
        _hashtable = StdUtil.getInstance().createHashtable()
        _geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
  }
    

    static getInstance() {
        return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON
    }
    

    construct new() {
    super()
    initFields_RaceTrackAdjacentDropCellPositionGenerator()
    }
    

    getFirstNonRoadAdjacentCellPosition(column, row) {
        var nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        var geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory()
        _surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt(column, JR.i32(row - 1))
        _surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt(column, JR.i32(row + 1))
        _surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt(JR.i32(column - 1), row)
        _surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt(JR.i32(column + 1), row)
        var baseRaceTrackGeographicMap = this.raceTrackGeographicMap
        var raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()
        var geographicMapCellPosition = null
        var raceTrackGeographicMapCellType = null
        if (true) {
            var index = _surroundingCellPositions.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            geographicMapCellPosition = _surroundingCellPositions[index]
            raceTrackGeographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)
            if (!raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition
                break
            }
            }
        }
        return nonRoadGeographicMapCellPosition
    }
    

    update(allBinaryGameLayerManager, geographicMapInterface) {
        _hashtable.put(AllBinaryGameLayerManager.ID, allBinaryGameLayerManager)
        super.update(allBinaryGameLayerManager, geographicMapInterface)
    }
    

    drop(allBinaryLayerManager, index) {
        var geographicMapCellPosition = this.list.get(index)
        var randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow())
        if ((randomGeographicMapCellPosition == null)) {
            return
        }
        var dropCellPositionHistory = DropCellPositionHistory.getInstance()
        if (!dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)) {
            var direction = _geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition)
            var objectCanBeNull = _hashtable.get(_groupCommonFactory.ID)
            if ((objectCanBeNull != null)) {
            } else {
                _hashtable.put(_groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
            }
            _hashtable.put(DirectionFactory.getInstance().NAME, direction)
            var point = randomGeographicMapCellPosition.getPoint()
            var x = point.getX()
            var y = point.getY()
            var z = point.getZ()
            var layerInterface = RaceTrackAdjacentDropLayerFactory.getInstance().getRandomInstance().getNextInstance(_hashtable, x, y, z)
            var baseRaceTrackGeographicMap = this.raceTrackGeographicMap
            var list = _layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD.new())
            if (dropCellPositionHistory.anyCellPositionWithDrop(list)) {
                return
            }
            var geographicMapCellType = null
            if (true) {
                var index2 = list.size()
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
index2 = JR.i32(index2 - 1)
return index2
}.call() >= 0))) break
                geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(list.get(index2))
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    return
                }
                }
            }
            dropCellPositionHistory.addAll(list, layerInterface)
            allBinaryLayerManager.append(layerInterface)
        }
    }
}

import "../../../../../../../../org/allbinary/game/identification/GroupCommonFactory" for GroupCommonFactory
import "../../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../../../../../org/allbinary/game/identification/BasicGroupFactory" for BasicGroupFactory
import "../../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil" for LayerCoveringCellPositionsUtil
import "../../../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" for GeographicMapDirectionUtil
import "../../../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionGeneratorInterface" for DropCellPositionGeneratorInterface
import "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap" for BaseRaceTrackGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory" for RaceTrackGeographicMapCellTypeFactory
import "../../../../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "./RaceTrackAdjacentDropLayerFactory" for RaceTrackAdjacentDropLayerFactory

