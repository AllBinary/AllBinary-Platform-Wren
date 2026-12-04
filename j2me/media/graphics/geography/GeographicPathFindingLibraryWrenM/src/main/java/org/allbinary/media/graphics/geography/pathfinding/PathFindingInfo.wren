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

import "../../../../../../allbinary_java" for JObject, JException, JR

class PathFindingInfo is JObject {
    static NULL_PATH_FINDING_INFO {
    if (__NULL_PATH_FINDING_INFO_set == null) {
      __NULL_PATH_FINDING_INFO_set = true
      __NULL_PATH_FINDING_INFO = PathFindingInfo.new(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance())
    }
    return __NULL_PATH_FINDING_INFO
  }
  static NULL_PATH_FINDING_INFO=(value) {
    __NULL_PATH_FINDING_INFO_set = true
    __NULL_PATH_FINDING_INFO = value
  }
  pathFinder { _pathFinder }
  pathFinder=(value) { _pathFinder = value }
  startPathFindingNodeList { _startPathFindingNodeList }
  startPathFindingNodeList=(value) { _startPathFindingNodeList = value }
  endPathFindingNodeList { _endPathFindingNodeList }
  endPathFindingNodeList=(value) { _endPathFindingNodeList = value }
  pathFindingNodeCostInfoFactoryInterface { _pathFindingNodeCostInfoFactoryInterface }
  pathFindingNodeCostInfoFactoryInterface=(value) { _pathFindingNodeCostInfoFactoryInterface = value }

  initFields_PathFindingInfo() {
    _pathFinder = null
    _startPathFindingNodeList = null
    _endPathFindingNodeList = null
    _pathFindingNodeCostInfoFactoryInterface = null
        _pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE
        
        
        
  }
    

    construct new(pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList) {
    super()
    initFields_PathFindingInfo()
        _pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface
        _startPathFindingNodeList = startPathFindingNodeList
        _endPathFindingNodeList = endPathFindingNodeList
    }
    

    getStartPathFindingNodeList() {
        return _startPathFindingNodeList
    }
    

    getEndPathFindingNodeList() {
        return _endPathFindingNodeList
    }
    

    getPathFinder() {
        return _pathFinder
    }
    

    addStartPathFindingNode(startPathFindingNode) {
        _startPathFindingNodeList.add(startPathFindingNode)
    }
    

    addEndPathFindingNode(endPathFindingNode) {
        _endPathFindingNodeList.add(endPathFindingNode)
    }
    

    setPathFinder(pathFinder) {
        _pathFinder = pathFinder
    }
    

    getPathFindingNodeCostInfoFactoryInterface() {
        return _pathFindingNodeCostInfoFactoryInterface
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "./PathFindingInfoInterface" for PathFindingInfoInterface
import "./PathFindingNodeCostInfoFactoryBase" for PathFindingNodeCostInfoFactoryBase
import "./GeographicPathFinderBase" for GeographicPathFinderBase
import "./PathFindingNode" for PathFindingNode

