/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class PathFindingNodeCostInfoFactoryBase is JObject {
    static NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE {
    if (__NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE_set == null) {
      __NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE_set = true
      __NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = PathFindingNodeCostInfoFactoryBase.new()
    }
    return __NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE
  }
  static NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE=(value) {
    __NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE_set = true
    __NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = value
  }

  initFields_PathFindingNodeCostInfoFactoryBase() {
  }

  construct new() {
    super()
    initFields_PathFindingNodeCostInfoFactoryBase()
  }
    

    create(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getTotalCost(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "./PathFindingNodeCostInfoFactoryBaseInterface" for PathFindingNodeCostInfoFactoryBaseInterface

