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

  initFields_PathFindingNodeCostInfoFactory() {
  }
    

    construct new(max) {
    super()
    initFields_PathFindingNodeCostInfoFactory()
    }
    

    create(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
    }
    

    getTotalCost(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        var geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition)
        var geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition)
        var raceTrackGeographicMapCellType = geographicMapCellType
        var raceTrackGeographicMapCellType2 = geographicMapCellType2
        return (raceTrackGeographicMapCellType.getTravelCost() + raceTrackGeographicMapCellType2.getTravelCost())
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType

