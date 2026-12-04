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
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory

class RaceTrackGeographicMapCellTypeFactory is GeographicMapCellTypeFactory {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = RaceTrackGeographicMapCellTypeFactory.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  EMPTY_CELL_TYPE { _EMPTY_CELL_TYPE }
  EMPTY_CELL_TYPE=(value) { _EMPTY_CELL_TYPE = value }
  EASY_CELL_TYPE { _EASY_CELL_TYPE }
  EASY_CELL_TYPE=(value) { _EASY_CELL_TYPE = value }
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
  FINISH_LINE_ROAD_CELL_TYPE { _FINISH_LINE_ROAD_CELL_TYPE }
  FINISH_LINE_ROAD_CELL_TYPE=(value) { _FINISH_LINE_ROAD_CELL_TYPE = value }

  initFields_RaceTrackGeographicMapCellTypeFactory() {
    _EMPTY_CELL_TYPE = null
    _EASY_CELL_TYPE = null
    _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null
    _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null
    _TOP_LEFT_TURN_ROAD_CELL_TYPE = null
    _TOP_RIGHT_TURN_ROAD_CELL_TYPE = null
    _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null
    _VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null
    _START_LINE_ROAD_CELL_TYPE = null
    _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null
    _FINISH_LINE_ROAD_CELL_TYPE = null
        _EMPTY_CELL_TYPE = GeographicMapCellType.new(0, -1)
        _EASY_CELL_TYPE = _EMPTY_CELL_TYPE
        
        
        
        
        
        
        
        
        _FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
  }
    

    static getInstance() {
        return RaceTrackGeographicMapCellTypeFactory.instanceC
    }
    

    construct new() {
    super()
    initFields_RaceTrackGeographicMapCellTypeFactory()
        var raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance()
        _BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        _BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        _TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
        _TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
        _HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        _VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        _START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
        _DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    }
    

    getStartType() {
        return _START_LINE_ROAD_CELL_TYPE.getType()
    }
    

    getEndType() {
        return _FINISH_LINE_ROAD_CELL_TYPE.getType()
    }
    

    getEmptyType() {
        return _EMPTY_CELL_TYPE.getType()
    }
    

    isPath(cellType) {
        if (((cellType != _EMPTY_CELL_TYPE) && (cellType != _EASY_CELL_TYPE))) {
            return true
        }
        return false
    }
}

import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "./RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "./RaceTrackGeographicMapCellTypes" for RaceTrackGeographicMapCellTypes

