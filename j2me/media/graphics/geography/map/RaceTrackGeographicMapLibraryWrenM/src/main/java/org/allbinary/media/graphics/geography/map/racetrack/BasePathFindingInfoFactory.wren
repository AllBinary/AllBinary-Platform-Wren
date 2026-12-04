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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class BasePathFindingInfoFactory is JObject {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_BasePathFindingInfoFactory() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    super()
    initFields_BasePathFindingInfoFactory()
  }
    

    init(geographicMapInterface, pathFindingInfo, mapArray) {
        class BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor is JObject {
  startLineId { _startLineId }
  startLineId=(value) { _startLineId = value }
  finishLineId { _finishLineId }
  finishLineId=(value) { _finishLineId = value }
  pathFindingInfoFactory { _pathFindingInfoFactory }
  pathFindingInfoFactory=(value) { _pathFindingInfoFactory = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  pathFindingInfo { _pathFindingInfo }
  pathFindingInfo=(value) { _pathFindingInfo = value }
  mapArray { _mapArray }
  mapArray=(value) { _mapArray = value }

  initFields_BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor() {
    _startLineId = 0
    _finishLineId = 0
    _pathFindingInfoFactory = null
    _geographicMapInterface = null
    _pathFindingInfo = null
    _mapArray = null
                
                
                
                
                
                
  }
            

            construct new(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) {
    super()
    initFields_BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor()
                _pathFindingInfoFactory = pathFindingInfoFactory
                _geographicMapInterface = geographicMapInterface
                _pathFindingInfo = pathFindingInfo
                _mapArray = mapArray
                var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
                _startLineId = raceTrackGeographicMapCellTypeFactory.getStartType()
                _finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType()
            }
            

            visit(tiledLayer, cellPosition) {
                var row = cellPosition.getRow()
                var column = cellPosition.getColumn()
                var jerror0 = Fiber.new {
                    var cellTypeId = _mapArray[row][column]
                    var geographicCellType = _geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId)
                    if ((geographicCellType == _startLineId)) {
                        _pathFindingInfoFactory.addStartPathFindingNode(_pathFindingInfo, cellPosition)
                    }
                    if ((geographicCellType == _finishLineId)) {
                        if ((geographicCellType == _startLineId)) {
                            _pathFindingInfoFactory.addEndPathFindingNode(_pathFindingInfo, _geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance(_geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()))
                        } else {
                            _pathFindingInfoFactory.addEndPathFindingNode(_pathFindingInfo, cellPosition)
                        }
                    }
                    var raceTrackGeographicMapCellTypeFactory = _geographicMapInterface.getGeographicMapCellTypeFactory()
                    var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition)
                    } else {
                    }
                }.try()
                if (jerror0 != null) {
                    var e = jerror0
                    var commonSeps = CommonSeps.getInstance()
                    _pathFindingInfoFactory.logUtil.put(StringMaker.new().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(_mapArray.count).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(_mapArray[0].count).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
                    Fiber.abort(e)
                }
            }
}

        geographicMapInterface.getGeographicMapCellPositionFactory().visit(BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor.new(this, geographicMapInterface, pathFindingInfo, mapArray))
    }
    

    addStartPathFindingNode(pathFindingInfo, startGeographicMapCellPosition) {
        pathFindingInfo.addStartPathFindingNode(PathFindingNode.new(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition))
    }
    

    addEndPathFindingNode(pathFindingInfo, endGeographicMapCellPosition) {
        pathFindingInfo.addEndPathFindingNode(PathFindingNode.new(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition))
    }
    

    getInstancePathFindingInfo(geographicMapInterface, graphArray) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNode" for PathFindingNode
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface" for GeographicMapCellPositionFactoryInitVisitorInterface
import "../../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "./RaceTrackRoadsGeographicMapCellHistoryFactory" for RaceTrackRoadsGeographicMapCellHistoryFactory

class BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor is JObject {
  startLineId { _startLineId }
  startLineId=(value) { _startLineId = value }
  finishLineId { _finishLineId }
  finishLineId=(value) { _finishLineId = value }
  pathFindingInfoFactory { _pathFindingInfoFactory }
  pathFindingInfoFactory=(value) { _pathFindingInfoFactory = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  pathFindingInfo { _pathFindingInfo }
  pathFindingInfo=(value) { _pathFindingInfo = value }
  mapArray { _mapArray }
  mapArray=(value) { _mapArray = value }

  initFields_BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor() {
    _startLineId = 0
    _finishLineId = 0
    _pathFindingInfoFactory = null
    _geographicMapInterface = null
    _pathFindingInfo = null
    _mapArray = null
                
                
                
                
                
                
  }
            

            construct new(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) {
    super()
    initFields_BasePathFindingInfoFactory_RaceTrackGeog79nitVisitor()
                _pathFindingInfoFactory = pathFindingInfoFactory
                _geographicMapInterface = geographicMapInterface
                _pathFindingInfo = pathFindingInfo
                _mapArray = mapArray
                var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
                _startLineId = raceTrackGeographicMapCellTypeFactory.getStartType()
                _finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType()
            }
            

            visit(tiledLayer, cellPosition) {
                var row = cellPosition.getRow()
                var column = cellPosition.getColumn()
                var jerror0 = Fiber.new {
                    var cellTypeId = _mapArray[row][column]
                    var geographicCellType = _geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId)
                    if ((geographicCellType == _startLineId)) {
                        _pathFindingInfoFactory.addStartPathFindingNode(_pathFindingInfo, cellPosition)
                    }
                    if ((geographicCellType == _finishLineId)) {
                        if ((geographicCellType == _startLineId)) {
                            _pathFindingInfoFactory.addEndPathFindingNode(_pathFindingInfo, _geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance(_geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()))
                        } else {
                            _pathFindingInfoFactory.addEndPathFindingNode(_pathFindingInfo, cellPosition)
                        }
                    }
                    var raceTrackGeographicMapCellTypeFactory = _geographicMapInterface.getGeographicMapCellTypeFactory()
                    var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition)
                    } else {
                    }
                }.try()
                if (jerror0 != null) {
                    var e = jerror0
                    var commonSeps = CommonSeps.getInstance()
                    _pathFindingInfoFactory.logUtil.put(StringMaker.new().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(_mapArray.count).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(_mapArray[0].count).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
                    Fiber.abort(e)
                }
            }
}

