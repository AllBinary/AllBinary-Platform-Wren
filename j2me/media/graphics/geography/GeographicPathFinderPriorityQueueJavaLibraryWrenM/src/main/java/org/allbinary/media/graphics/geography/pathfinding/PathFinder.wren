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
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./GeographicPathFinderBase" for GeographicPathFinderBase

class PathFinder is GeographicPathFinderBase {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  basicArrayListUtil { _basicArrayListUtil }
  basicArrayListUtil=(value) { _basicArrayListUtil = value }
  mathUtil { _mathUtil }
  mathUtil=(value) { _mathUtil = value }
  openPriorityQueue { _openPriorityQueue }
  openPriorityQueue=(value) { _openPriorityQueue = value }
  closedSet { _closedSet }
  closedSet=(value) { _closedSet = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  costArray { _costArray }
  costArray=(value) { _costArray = value }

  initFields_PathFinder() {
    _logUtil = null
    _basicArrayListUtil = null
    _mathUtil = null
    _openPriorityQueue = null
    _closedSet = null
    _geographicMapInterface = null
    _costArray = null
        _logUtil = LogUtil.getInstance()
        _basicArrayListUtil = BasicArrayListUtil.getInstance()
        _mathUtil = MathUtil.getInstance()
        _openPriorityQueue = ABPriorityQueue.new()
        _closedSet = ABHashSet.new()
        _geographicMapInterface = NullUtil.getInstance().NULL_OBJECT
        _costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
  }

  construct new() {
    super()
    initFields_PathFinder()
  }
    

    init(geographicMapInterface) {
        _geographicMapInterface = geographicMapInterface
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        _costArray = JR.listOf(tiledLayer.getColumns(), Fn.new { List.filled(tiledLayer.getRows(), null) })
        var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var node = null
        var sizeX = _costArray.count
        var sizeY = _costArray[0].count
        if (true) {
            var column = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    column = JR.i32(column + 1)
                }
                jfirst = false
                if (!((column < sizeX))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < sizeY))) break
                var geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row))
                var raceTrackGeographicMapCellType = geographicMapCellType
                node = PathFindingNodeCost.new(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), PathFindingNodeCostInfo.new(raceTrackGeographicMapCellType.getTravelCost(), -1))
                _costArray[column][row] = node
                }
            }
            }
        }
    }
    

    searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        var jerror0 = Fiber.new {
            return this.search(startPathFindingNodeList.get(0), endPathFindingNodeList.get(0))
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "search", e)
            return _basicArrayListUtil.getImmutableInstance()
        }
    }
    

    searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        if ((multipassState.step == 0)) {
            multipassState.step = JR.i32(multipassState.step + 1)
        } else if ((multipassState.step == 1)) {
            this.searchStart(startPathFindingNodeList.get(0), endPathFindingNodeList.get(0), multipassState)
        } else if ((multipassState.step == 2)) {
            return this.searchN(startPathFindingNodeList.get(0), endPathFindingNodeList.get(0), multipassState)
        }
        return _basicArrayListUtil.getImmutableInstance()
    }
    

    search(startPathFindingNode, endPathFindingNode) {
        var list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
        var pathList = BasicArrayListD.new()
        pathList.add(list)
        return pathList
    }
    

    searchStart(startPathFindingNode, endPathFindingNode, multipassState) {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
    }
    

    searchN(startPathFindingNode, endPathFindingNode, multipassState) {
        var list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
        if ((list == null)) {
            return _basicArrayListUtil.getImmutableInstance()
        }
        var pathList = BasicArrayListD.new()
        pathList.add(list)
        multipassState.iteration = 0
        multipassState.step = 0
        return pathList
    }
    

    findPath(start, target) {
        _openPriorityQueue.clear()
        _closedSet.clear()
        var discoveryCalculation = 0
        var node = null
        var targetColumn = target.getColumn()
        var targetRow = target.getRow()
        var sizeX = _costArray.count
        var sizeY = _costArray[0].count
        if (true) {
            var column = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    column = JR.i32(column + 1)
                }
                jfirst = false
                if (!((column < sizeX))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < sizeY))) break
                discoveryCalculation = (_mathUtil.abs(JR.i32(column - targetColumn)) + _mathUtil.abs(JR.i32(row - targetRow)))
                node = _costArray[column][row]
                node.pathFindingNodeCostInfoP.totalCostP = 0
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                }
            }
            }
        }
        var startNode = _costArray[start.getColumn()][start.getRow()]
        _openPriorityQueue.add(startNode)
        var geographicMapInterface = _geographicMapInterface
        var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var targetNode = _costArray[target.getColumn()][target.getRow()]
        var current = null
        if (true) {
            var jfirst = true
            while (jfirst || !_openPriorityQueue.isEmpty()) {
                jfirst = false
            current = _openPriorityQueue.poll()
            _closedSet.add(current)
            if (current.equals(targetNode)) {
                return this.extractPath(start, current)
            }
            var neighbor = null
            var neighborInfo = null
            var calculatedCost = 0
            if (true) {
                var column = (current.geographicMapCellPosition.getColumn() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < (current.geographicMapCellPosition.getColumn() + 2)))) break
                if (true) {
                    var row = (current.geographicMapCellPosition.getRow() - 1)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 1)
                        }
                        jfirst = false
                        if (!((row < (current.geographicMapCellPosition.getRow() + 2)))) break
                    if ((((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns())) && (row < allBinaryTiledLayer.getRows())) && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)))) {
                        neighbor = _costArray[column][row]
                        if (_closedSet.contains(neighbor)) {
                            continue
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP)
                        if (((calculatedCost < neighborInfo.totalCostP) || !_openPriorityQueue.contains(neighbor))) {
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            if (!_openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    _openPriorityQueue.add(neighbor)
                                }
                            }
                        }
                    }
                    }
                }
                }
            }
            }
        }
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    findPathStart(start, target, multipassState) {
        _openPriorityQueue.clear()
        _closedSet.clear()
        var discoveryCalculation = 0
        var node = null
        var targetColumn = target.getColumn()
        var targetRow = target.getRow()
        var sizeX = _costArray.count
        var sizeY = _costArray[0].count
        if (true) {
            var column = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    column = JR.i32(column + 1)
                }
                jfirst = false
                if (!((column < sizeX))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < sizeY))) break
                discoveryCalculation = (_mathUtil.abs(JR.i32(column - targetColumn)) + _mathUtil.abs(JR.i32(row - targetRow)))
                node = _costArray[column][row]
                node.pathFindingNodeCostInfoP.totalCostP = 0
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                }
            }
            }
        }
        var startNode = _costArray[start.getColumn()][start.getRow()]
        _openPriorityQueue.add(startNode)
        multipassState.step = JR.i32(multipassState.step + 1)
    }
    

    findPathEnd(start, target, multipassState) {
        var geographicMapInterface = _geographicMapInterface
        var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var targetNode = _costArray[target.getColumn()][target.getRow()]
        var current = null
        var total = 0
        if (true) {
            var jfirst = true
            while (jfirst || !_openPriorityQueue.isEmpty()) {
                jfirst = false
            current = _openPriorityQueue.poll()
            _closedSet.add(current)
            if (current.equals(targetNode)) {
                return this.extractPath(start, current)
            }
            var neighbor = null
            var neighborInfo = null
            var calculatedCost = 0
            if (true) {
                var column = (current.geographicMapCellPosition.getColumn() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < (current.geographicMapCellPosition.getColumn() + 2)))) break
                if (true) {
                    var row = (current.geographicMapCellPosition.getRow() - 1)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 1)
                        }
                        jfirst = false
                        if (!((row < (current.geographicMapCellPosition.getRow() + 2)))) break
                    if ((((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns())) && (row < allBinaryTiledLayer.getRows())) && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)))) {
                        neighbor = _costArray[column][row]
                        if (_closedSet.contains(neighbor)) {
                            continue
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP)
                        if (((calculatedCost < neighborInfo.totalCostP) || !_openPriorityQueue.contains(neighbor))) {
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            if (!_openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    _openPriorityQueue.add(neighbor)
                                }
                            }
                        }
                    }
                    }
                }
                }
            }
            total = JR.i32(total + 1)
            if ((total > 10)) {
                return _basicArrayListUtil.getImmutableInstance()
            }
            }
        }
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    extractPath(start, current) {
        var path = BasicArrayListD.new()
        while ((current.parent != NullUtil.getInstance().NULL_OBJECT)) {
            path.add(current.geographicMapCellPosition)
            current = current.parent
        }
        path.add(start)
        _basicArrayListUtil.reverse(path)
        return path
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/math/MathUtil" for MathUtil
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "../../../../../../org/allbinary/util/ABHashSet" for ABHashSet
import "../../../../../../org/allbinary/util/ABPriorityQueue" for ABPriorityQueue
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "./PathFindingNodeCost" for PathFindingNodeCost
import "./PathFindingNodeCostInfo" for PathFindingNodeCostInfo
import "./PathFindingNode" for PathFindingNode
import "./MultipassState" for MultipassState

