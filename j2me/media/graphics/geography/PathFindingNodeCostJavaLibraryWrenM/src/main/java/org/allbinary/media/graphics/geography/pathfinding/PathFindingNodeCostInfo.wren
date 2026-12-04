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

class PathFindingNodeCostInfo is JObject {
  pathFindingNodeCostInfoData { _pathFindingNodeCostInfoData }
  pathFindingNodeCostInfoData=(value) { _pathFindingNodeCostInfoData = value }
  costFromStartP { _costFromStartP }
  costFromStartP=(value) { _costFromStartP = value }
  costToEndP { _costToEndP }
  costToEndP=(value) { _costToEndP = value }
  totalCostP { _totalCostP }
  totalCostP=(value) { _totalCostP = value }

  initFields_PathFindingNodeCostInfo() {
    _pathFindingNodeCostInfoData = null
    _costFromStartP = 0
    _costToEndP = 0
    _totalCostP = 0
        _pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance()
        
        
        _totalCostP = 0
  }
    

    construct new(costFromStart, costToGoal) {
    super()
    initFields_PathFindingNodeCostInfo()
        _costFromStartP = costFromStart
        _costToEndP = costToGoal
        this.setCalculatedTotalCost()
    }
    

    setCostToEnd(costToEnd) {
        _costToEndP = costToEnd
    }
    

    setTotalCost(totalCost) {
        _totalCostP = totalCost
    }
    

    setCalculatedTotalCost() {
        _totalCostP = JR.i32(_costFromStartP + _costToEndP)
        if ((_totalCostP > _pathFindingNodeCostInfoData.MAX_NODE_COST)) {
            Fiber.abort(JR.exception("Exception", "Max Cost Exceeded"))
        }
    }
    

    setCostFromStart(cost) {
        _costFromStartP = cost
    }
    

    addCostFromStart(cost) {
        _costFromStartP = JR.i32(_costFromStartP + cost)
    }
    

    compareTo(pathFindingNodeCostInfo) {
        if ((_totalCostP < pathFindingNodeCostInfo.totalCostP)) {
            return -1
        } else if ((_totalCostP > pathFindingNodeCostInfo.totalCostP)) {
            return 1
        }
        return 0
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(JR.className(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append("CostFromStart: ")
        stringBuffer.appendlong(_costFromStartP)
        stringBuffer.append(" CostToEnd: ")
        stringBuffer.appendlong(_costToEndP)
        stringBuffer.append(" TotalCost: ")
        stringBuffer.appendlong(_totalCostP)
        return stringBuffer.toString()
    }
}

import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../../../java/lang/Comparable" for Comparable
import "./PathFindingNodeCostInfoData" for PathFindingNodeCostInfoData

