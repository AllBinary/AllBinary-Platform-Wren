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

class PathFindingNodeCostInfoData is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PathFindingNodeCostInfoData.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  MAX_TOTAL_COST { _MAX_TOTAL_COST }
  MAX_TOTAL_COST=(value) { _MAX_TOTAL_COST = value }
  MAX_NODE_COST { _MAX_NODE_COST }
  MAX_NODE_COST=(value) { _MAX_NODE_COST = value }

  initFields_PathFindingNodeCostInfoData() {
    _MAX_TOTAL_COST = 0
    _MAX_NODE_COST = 0
        _MAX_TOTAL_COST = Integer.MAX_VALUE
        _MAX_NODE_COST = JR.idiv(Integer.MAX_VALUE, 10000)
  }
    

    static getInstance() {
        return PathFindingNodeCostInfoData.instance
    }
    

    construct new() {
    super()
    initFields_PathFindingNodeCostInfoData()
    }
}

import "../../../../../../java/lang/Integer" for Integer

