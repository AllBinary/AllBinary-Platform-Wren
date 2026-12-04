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
import "./BasePathFinderGraphVisitor" for BasePathFinderGraphVisitor

//1.4.2
class PathFinderGraphHackVisitor is BasePathFinderGraphVisitor {

  initFields_PathFinderGraphHackVisitor() {
  }
    

    construct new(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        super(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    }
    

    visit(graph, startPathFindingNodeList, endPathFindingNodeList) {
        this.fixStart(graph, startPathFindingNodeList)
        this.fixEnd(graph, endPathFindingNodeList)
        this.fixOverPassEdges(graph)
    }
    

    fixStart(graph, startPathFindingNodeList) {
    }
    

    fixEnd(graph, endPathFindingNodeList) {
    }
    

    fixOverPassEdges(graph) {
    }
    

    fixPath(startPathFindingNodeList, endPathFindingNodeList, pathList) {
    }
    

    removeOverPassEdges(pathList) {
    }
    

    isValid(graphPath) {
        return false
    }
}

import "../../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap

