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

class RaceTrackGeographicMapCellTypes is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RaceTrackGeographicMapCellTypes.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  BOTTOM_LEFT_TURN_ROAD_CELL_TYPE { _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE }
  BOTTOM_LEFT_TURN_ROAD_CELL_TYPE=(value) { _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = value }
  BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE { _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE }
  BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE=(value) { _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = value }
  TOP_LEFT_TURN_ROAD_CELL_TYPE { _TOP_LEFT_TURN_ROAD_CELL_TYPE }
  TOP_LEFT_TURN_ROAD_CELL_TYPE=(value) { _TOP_LEFT_TURN_ROAD_CELL_TYPE = value }
  TOP_RIGHT_TURN_ROAD_CELL_TYPE { _TOP_RIGHT_TURN_ROAD_CELL_TYPE }
  TOP_RIGHT_TURN_ROAD_CELL_TYPE=(value) { _TOP_RIGHT_TURN_ROAD_CELL_TYPE = value }
  HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE { _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE }
  HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE=(value) { _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = value }
  VERTICAL_STRAIGHT_ROAD_CELL_TYPE { _VERTICAL_STRAIGHT_ROAD_CELL_TYPE }
  VERTICAL_STRAIGHT_ROAD_CELL_TYPE=(value) { _VERTICAL_STRAIGHT_ROAD_CELL_TYPE = value }
  START_LINE_ROAD_CELL_TYPE { _START_LINE_ROAD_CELL_TYPE }
  START_LINE_ROAD_CELL_TYPE=(value) { _START_LINE_ROAD_CELL_TYPE = value }
  DEFAULT_FINISH_LINE_ROAD_CELL_TYPE { _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE }
  DEFAULT_FINISH_LINE_ROAD_CELL_TYPE=(value) { _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = value }

  initFields_RaceTrackGeographicMapCellTypes() {
    _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null
    _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null
    _TOP_LEFT_TURN_ROAD_CELL_TYPE = null
    _TOP_RIGHT_TURN_ROAD_CELL_TYPE = null
    _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null
    _VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null
    _START_LINE_ROAD_CELL_TYPE = null
    _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null
        
        
        
        
        
        
        
        
  }
    

    static getInstance() {
        return RaceTrackGeographicMapCellTypes.instance
    }
    

    construct new() {
    super()
    initFields_RaceTrackGeographicMapCellTypes()
        _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Bottom Left Turn", 1, 1, 0)
        _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Bottom Right Turn", 2, 1, 0)
        _TOP_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Top Left Turn", 3, 1, 0)
        _TOP_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Top Right Turne", 4, 1, 0)
        _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Horizontal Straight", 5, 1, 0)
        _VERTICAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Vertical Straight", 6, 1, 0)
        _START_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Start Line", 7, 1, 0)
        _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new("Finish Line", 8, 1, 0)
    }
}

import "./RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType

