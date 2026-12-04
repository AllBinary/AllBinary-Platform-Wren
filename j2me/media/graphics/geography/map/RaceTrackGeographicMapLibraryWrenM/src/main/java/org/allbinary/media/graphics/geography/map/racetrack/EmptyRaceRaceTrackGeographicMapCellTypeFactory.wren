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

import "../../../../../../../allbinary_java" for JObject, JException, JR
import "./RaceTrackGeographicMapCellTypeFactory" for RaceTrackGeographicMapCellTypeFactory

class EmptyRaceRaceTrackGeographicMapCellTypeFactory is RaceTrackGeographicMapCellTypeFactory {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = EmptyRaceRaceTrackGeographicMapCellTypeFactory.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }

  initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
  }
    

    static getInstance() {
        return EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC
    }
    

    construct new() {
    super()
    initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
        var commonStrings = CommonStrings.getInstance()
        this.EMPTY_CELL_TYPE = RaceTrackGeographicMapCellType.new(commonStrings.EMPTY, 0, PathFindingNodeCostInfoData.getInstance().MAX_NODE_COST, 1)
        this.EASY_CELL_TYPE = RaceTrackGeographicMapCellType.new("Easy", 19, 1, 0)
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    }
}

import "../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData" for PathFindingNodeCostInfoData
import "./RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType

