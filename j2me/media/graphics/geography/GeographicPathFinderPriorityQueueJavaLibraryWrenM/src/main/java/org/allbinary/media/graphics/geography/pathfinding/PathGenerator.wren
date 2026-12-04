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

class PathGenerator is JObject {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = PathGenerator.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initFields_PathGenerator() {
  }
    

    static getInstance() {
        return PathGenerator.SINGLETON
    }
    

    construct new() {
    super()
    initFields_PathGenerator()
    }
    

    init(geographicMapInterface, totalPaths) {
    }
    

    getInstanceNoCache(geographicMapInterface, pathFindingInfo, totalPaths) {
        var geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths)
        return geographicMapCellPositionBasicArrayList
    }
    

    createList(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    create(geographicMapInterface, pathFindingInfo, totalPaths) {
        var startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList()
        var endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList()
        var geographicPathFinderInterface = pathFindingInfo.getPathFinder()
        var geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        return geographicMapCellPositionBasicArrayList
    }
    

    createN(geographicMapInterface, pathFindingInfo, totalPaths, multipassState) {
        var startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList()
        var endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList()
        var geographicPathFinderInterface = pathFindingInfo.getPathFinder()
        var geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        return geographicMapCellPositionBasicArrayList
    }
    

    isValid(pathList, geographicMapCellHistory) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./PathGeneratorInterface" for PathGeneratorInterface
import "./PathFindingInfo" for PathFindingInfo
import "./GeographicPathFinderBase" for GeographicPathFinderBase
import "./MultipassState" for MultipassState

