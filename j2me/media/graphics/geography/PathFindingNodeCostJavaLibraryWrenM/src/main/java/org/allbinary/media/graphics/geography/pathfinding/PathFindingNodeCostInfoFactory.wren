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
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./PathFindingNodeCostInfoFactoryBase" for PathFindingNodeCostInfoFactoryBase

class PathFindingNodeCostInfoFactory is PathFindingNodeCostInfoFactoryBase {
  pathFindingNodeCostInfoAdjacencyList { _pathFindingNodeCostInfoAdjacencyList }
  pathFindingNodeCostInfoAdjacencyList=(value) { _pathFindingNodeCostInfoAdjacencyList = value }

  initFields_PathFindingNodeCostInfoFactory() {
    _pathFindingNodeCostInfoAdjacencyList = null
        
  }
    

    construct new(max) {
    super()
    initFields_PathFindingNodeCostInfoFactory()
        _pathFindingNodeCostInfoAdjacencyList = JR.listOf(max, Fn.new { List.filled(max, null) })
    }
    

    create(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
    }
    

    getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        var pathFindingNodeCostInfo = this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition)
        if ((pathFindingNodeCostInfo == null)) {
            pathFindingNodeCostInfo = PathFindingNodeCostInfo.new(costFromStart, costToEnd)
            pathFindingNodeCostInfo.setCalculatedTotalCost()
            _pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart)
            pathFindingNodeCostInfo.setCostToEnd(costToEnd)
            pathFindingNodeCostInfo.setCalculatedTotalCost()
        }
        return pathFindingNodeCostInfo
    }
    

    getInstance(goingToFromGeographicMapCellPosition, geographicMapCellPosition) {
        return _pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()]
    }
    

    getTotalCost(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        return this.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "./PathFindingNodeCostInfo" for PathFindingNodeCostInfo

