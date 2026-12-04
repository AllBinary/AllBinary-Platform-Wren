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
import "./PathFindingNode" for PathFindingNode

class PathFindingNodeCost is PathFindingNode {
    static NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY {
    if (__NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY_set == null) {
      __NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY_set = true
      __NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    return __NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
  }
  static NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY=(value) {
    __NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY_set = true
    __NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = value
  }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  pathFindingNodeCostInfoP { _pathFindingNodeCostInfoP }
  pathFindingNodeCostInfoP=(value) { _pathFindingNodeCostInfoP = value }

  initFields_PathFindingNodeCost() {
    _commonSeps = null
    _pathFindingNodeCostInfoP = null
        _commonSeps = CommonSeps.getInstance()
        
  }
    

    construct new(parent, geographicMapCellPosition, pathFindingNodeCostInfo) {
        super(parent, geographicMapCellPosition)
        initFields_PathFindingNodeCost()
        _pathFindingNodeCostInfoP = pathFindingNodeCostInfo
        if ((this.geographicMapCellPosition == null)) {
            Fiber.abort(JR.exception("Exception", "No GeographicMapCellPosition"))
        }
        if ((this.getPathFindingNodeCostInfo() == null)) {
            Fiber.abort(JR.exception("Exception", "No PathFindingNodeCostInfo"))
        }
    }
    

    getPathFindingNodeCostInfo() {
        return _pathFindingNodeCostInfoP
    }
    

    setPathFindingNodeCostInfo(pathFindingNodeCostInfo) {
        _pathFindingNodeCostInfoP = pathFindingNodeCostInfo
    }
    

    compareTo(pathFindingNodeCost) {
        return _pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP)
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(JR.className(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append(this.getPathFindingNodeCostInfo().toString())
        stringBuffer.append(" Path: ")
        stringBuffer.append(this.geographicMapCellPosition.toString())
        var pathFindingNode = this.parent
        while ((pathFindingNode != null)) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString())
            stringBuffer.append(_commonSeps.SPACE)
            pathFindingNode = pathFindingNode.parent
        }
        return stringBuffer.toString()
    }
}

import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../../../java/lang/Comparable" for Comparable
import "./PathFindingNodeCostInfo" for PathFindingNodeCostInfo

