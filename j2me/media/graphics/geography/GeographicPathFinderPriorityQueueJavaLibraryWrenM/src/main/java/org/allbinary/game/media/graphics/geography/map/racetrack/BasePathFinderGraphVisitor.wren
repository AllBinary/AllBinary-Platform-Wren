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
import "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase" for PathFinderGraphVisitorBase

//1.4.2
class BasePathFinderGraphVisitor is PathFinderGraphVisitorBase {
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  edgeMinimum { _edgeMinimum }
  edgeMinimum=(value) { _edgeMinimum = value }
  minPathWeight { _minPathWeight }
  minPathWeight=(value) { _minPathWeight = value }
  maxPathWeight { _maxPathWeight }
  maxPathWeight=(value) { _maxPathWeight = value }

  initFields_BasePathFinderGraphVisitor() {
    _geographicMapInterface = null
    _edgeMinimum = 0
    _minPathWeight = 0
    _maxPathWeight = 0
        
        
        
        
  }
    

    construct new(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
    super()
    initFields_BasePathFinderGraphVisitor()
        _geographicMapInterface = geographicMapInterface
        _edgeMinimum = edgeMinimum
        _minPathWeight = minPathWeight
        _maxPathWeight = maxPathWeight
    }
    

    visit(graph, startPathFindingNodeList, endPathFindingNodeList) {
    }
    

    fixPath(startPathFindingNodeList, endPathFindingNodeList, pathList) {
        var startPathFindingNode = null
        if (true) {
            var index = JR.i32(startPathFindingNodeList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            startPathFindingNode = startPathFindingNodeList.get(index)
            pathList.remove(startPathFindingNode.geographicMapCellPosition)
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition)
            }
        }
    }
    

    isValid(graphPath) {
        return false
    }
    

    getInvalidReason(graphPath) {
        return StringUtil.getInstance().EMPTY_STRING
    }
}

import "../../../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNode" for PathFindingNode
import "../../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

