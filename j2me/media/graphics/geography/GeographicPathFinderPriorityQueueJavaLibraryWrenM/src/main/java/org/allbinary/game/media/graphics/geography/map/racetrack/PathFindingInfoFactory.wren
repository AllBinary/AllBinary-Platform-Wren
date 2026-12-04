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
// package org.allbinary.game.media.graphics.geography.map.racetrack

import "../../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory" for BasePathFindingInfoFactory

//1.4.2
class PathFindingInfoFactory is BasePathFindingInfoFactory {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PathFindingInfoFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static MAX {
    if (__MAX_set == null) {
      __MAX_set = true
      __MAX = 32768
    }
    return __MAX
  }
  static MAX=(value) {
    __MAX_set = true
    __MAX = value
  }
  pathFindingInfo { _pathFindingInfo }
  pathFindingInfo=(value) { _pathFindingInfo = value }
  pathFinder { _pathFinder }
  pathFinder=(value) { _pathFinder = value }

  initFields_PathFindingInfoFactory() {
    _pathFindingInfo = null
    _pathFinder = null
        
        
  }
    

    static getInstance() {
        return PathFindingInfoFactory.instance
    }
    

    static initMax(max) {
        PathFindingInfoFactory.MAX = max
    }
    

    construct new() {
    super()
    initFields_PathFindingInfoFactory()
        _pathFindingInfo = PathFindingInfo.new(PathFindingNodeCostInfoFactory.new(PathFindingInfoFactory.MAX), BasicArrayListS.new(1), BasicArrayListS.new(1))
        _pathFinder = PathFinder.new()
    }
    

    getInstancePathFindingInfo(geographicMapInterface, mapArray) {
        var pathFindingInfo = PathFindingInfo.new(_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), BasicArrayListS.new(1), BasicArrayListS.new(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init()
        this.init(geographicMapInterface, pathFindingInfo, mapArray)
        _pathFinder.init(geographicMapInterface)
        pathFindingInfo.setPathFinder(_pathFinder)
        return pathFindingInfo
    }
    

    init(geographicMapInterface, pathFindingInfo, mapArray) {
        super.init(geographicMapInterface, pathFindingInfo, mapArray)
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray)
    }
    

    buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, cellPosition) {
    }
    

    buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray) {
        var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var totalColumns = allBinaryTiledLayer.getColumns()
        var totalRows = allBinaryTiledLayer.getRows()
        if (true) {
            var column = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    column = JR.i32(column + 1)
                }
                jfirst = false
                if (!((column < totalColumns))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < totalRows))) break
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row))
                }
            }
            }
        }
    }
}

import "../../../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" for RaceTrackRoadsGeographicMapCellHistoryFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinder" for PathFinder
import "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory" for PathFindingNodeCostInfoFactory
import "../../../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS

