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

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class RaceTrackStartPointUtil is JObject {

  initFields_RaceTrackStartPointUtil() {
  }

  construct new() {
    super()
    initFields_RaceTrackStartPointUtil()
  }
    

    static get(geographicMapInterface, pathFindingInfo, index) {
        var list = pathFindingInfo.getStartPathFindingNodeList()
        var startPathFindingNode = list.get(index)
        var geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
        var point = geographicMapCellPosition.getPoint()
        return PointFactory.getInstance().createXY(point.getX(), (point.getY() + geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight()))
    }
}

import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNode" for PathFindingNode

