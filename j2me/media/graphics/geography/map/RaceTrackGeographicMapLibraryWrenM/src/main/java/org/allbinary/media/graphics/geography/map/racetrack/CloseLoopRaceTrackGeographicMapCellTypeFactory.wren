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

class CloseLoopRaceTrackGeographicMapCellTypeFactory is RaceTrackGeographicMapCellTypeFactory {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = CloseLoopRaceTrackGeographicMapCellTypeFactory.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }

  initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory() {
  }
    

    static getInstance() {
        return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC
    }
    

    construct new() {
    super()
    initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory()
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE
    }
}

import "./EmptyRaceRaceTrackGeographicMapCellTypeFactory" for EmptyRaceRaceTrackGeographicMapCellTypeFactory

