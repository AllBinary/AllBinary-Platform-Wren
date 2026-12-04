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

class GeographicMapCellPathHistoryInfo is JObject {
  previousGeographicMapCellPosition { _previousGeographicMapCellPosition }
  previousGeographicMapCellPosition=(value) { _previousGeographicMapCellPosition = value }
  previousOnPathGeographicMapCellPosition { _previousOnPathGeographicMapCellPosition }
  previousOnPathGeographicMapCellPosition=(value) { _previousOnPathGeographicMapCellPosition = value }
  nextUnvisitedOnPathGeographicMapCellPosition { _nextUnvisitedOnPathGeographicMapCellPosition }
  nextUnvisitedOnPathGeographicMapCellPosition=(value) { _nextUnvisitedOnPathGeographicMapCellPosition = value }
  nextOnPathGeographicMapCellPosition { _nextOnPathGeographicMapCellPosition }
  nextOnPathGeographicMapCellPosition=(value) { _nextOnPathGeographicMapCellPosition = value }
  nextChosenOnPathGeographicMapCellPosition { _nextChosenOnPathGeographicMapCellPosition }
  nextChosenOnPathGeographicMapCellPosition=(value) { _nextChosenOnPathGeographicMapCellPosition = value }

  initFields_GeographicMapCellPathHistoryInfo() {
    _previousGeographicMapCellPosition = null
    _previousOnPathGeographicMapCellPosition = null
    _nextUnvisitedOnPathGeographicMapCellPosition = null
    _nextOnPathGeographicMapCellPosition = null
    _nextChosenOnPathGeographicMapCellPosition = null
        _previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  }

  construct new() {
    super()
    initFields_GeographicMapCellPathHistoryInfo()
  }
    

    getPreviousGeographicMapCellPosition() {
        return _previousGeographicMapCellPosition
    }
    

    setPreviousGeographicMapCellPosition(previousGeographicMapCellPosition) {
        _previousGeographicMapCellPosition = previousGeographicMapCellPosition
    }
    

    getPreviousOnPathGeographicMapCellPosition() {
        return _previousOnPathGeographicMapCellPosition
    }
    

    setPreviousOnPathGeographicMapCellPosition(previousOnPathGeographicMapCellPosition) {
        _previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition
    }
    

    getNextUnvisitedOnPathGeographicMapCellPosition() {
        return _nextUnvisitedOnPathGeographicMapCellPosition
    }
    

    setNextUnvisitedOnPathGeographicMapCellPosition(nextUnvisitedOnPathGeographicMapCellPosition) {
        _nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition
    }
    

    getNextOnPathGeographicMapCellPosition() {
        return _nextOnPathGeographicMapCellPosition
    }
    

    setNextOnPathGeographicMapCellPosition(nextOnPathGeographicMapCellPosition) {
        _nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition
    }
    

    getNextChosenOnPathGeographicMapCellPosition() {
        return _nextChosenOnPathGeographicMapCellPosition
    }
    

    setNextChosenOnPathGeographicMapCellPosition(nextChosenOnPathGeographicMapCellPosition) {
        _nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition
    }
}

import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory

