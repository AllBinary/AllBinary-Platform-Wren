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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeographicMapCellPositionTracking is JObject {
  currentGeographicMapCellPosition { _currentGeographicMapCellPosition }
  currentGeographicMapCellPosition=(value) { _currentGeographicMapCellPosition = value }
  previousGeographicMapCellPosition { _previousGeographicMapCellPosition }
  previousGeographicMapCellPosition=(value) { _previousGeographicMapCellPosition = value }
  newGeographicMapCellPosition { _newGeographicMapCellPosition }
  newGeographicMapCellPosition=(value) { _newGeographicMapCellPosition = value }
  currentCellType { _currentCellType }
  currentCellType=(value) { _currentCellType = value }

  initFields_GeographicMapCellPositionTracking() {
    _currentGeographicMapCellPosition = null
    _previousGeographicMapCellPosition = null
    _newGeographicMapCellPosition = null
    _currentCellType = null
        _currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
  }
    

    construct new() {
    super()
    initFields_GeographicMapCellPositionTracking()
    }
    

    getCurrentOverCellType(geographicMap) {
        var geographicMapCellPosition = _currentGeographicMapCellPosition
        if ((geographicMapCellPosition != _previousGeographicMapCellPosition)) {
            _currentCellType = geographicMap.getCellTypeAt(geographicMapCellPosition)
        }
        return _currentCellType
    }
    

    updateStart(gameCanvasInterface, layer) {
        if ((gameCanvasInterface != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager()
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            _newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY((layer.getXP() + layer.getHalfWidth()), (layer.getYP() + layer.getHalfHeight()))
            if ((_newGeographicMapCellPosition != _currentGeographicMapCellPosition)) {
                _currentGeographicMapCellPosition = _newGeographicMapCellPosition
                return true
            }
        }
        return false
    }
    

    updateEnd() {
        if ((_currentGeographicMapCellPosition != _previousGeographicMapCellPosition)) {
            _previousGeographicMapCellPosition = _currentGeographicMapCellPosition
            return true
        }
        return false
    }
    

    getPreviousGeographicMapCellPosition() {
        return _previousGeographicMapCellPosition
    }
    

    getCurrentGeographicMapCellPosition() {
        return _currentGeographicMapCellPosition
    }
}

import "../../../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvasInterface" for AllBinaryGameCanvasInterface
import "../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "./SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./GeographicMapCellType" for GeographicMapCellType
import "./BasicGeographicMap" for BasicGeographicMap
import "./GeographicMapCompositeInterface" for GeographicMapCompositeInterface

