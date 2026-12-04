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

class RaceTrackData is JObject {
  tileSetImage { _tileSetImage }
  tileSetImage=(value) { _tileSetImage = value }
  miniTileSetImage { _miniTileSetImage }
  miniTileSetImage=(value) { _miniTileSetImage = value }
  cellWidth { _cellWidth }
  cellWidth=(value) { _cellWidth = value }
  cellHeight { _cellHeight }
  cellHeight=(value) { _cellHeight = value }
  miniCellWidth { _miniCellWidth }
  miniCellWidth=(value) { _miniCellWidth = value }
  miniCellHeight { _miniCellHeight }
  miniCellHeight=(value) { _miniCellHeight = value }
  mapArray { _mapArray }
  mapArray=(value) { _mapArray = value }
  cellTypeIdToGeographicMapCellTypeArray { _cellTypeIdToGeographicMapCellTypeArray }
  cellTypeIdToGeographicMapCellTypeArray=(value) { _cellTypeIdToGeographicMapCellTypeArray = value }
  NO_OVER_PASSES_ARRAY { _NO_OVER_PASSES_ARRAY }
  NO_OVER_PASSES_ARRAY=(value) { _NO_OVER_PASSES_ARRAY = value }
  overPassGeographicMapCellPositionArray { _overPassGeographicMapCellPositionArray }
  overPassGeographicMapCellPositionArray=(value) { _overPassGeographicMapCellPositionArray = value }
  id { _id }
  id=(value) { _id = value }

  initFields_RaceTrackData() {
    _tileSetImage = null
    _miniTileSetImage = null
    _cellWidth = 0
    _cellHeight = 0
    _miniCellWidth = 0
    _miniCellHeight = 0
    _mapArray = null
    _cellTypeIdToGeographicMapCellTypeArray = null
    _NO_OVER_PASSES_ARRAY = null
    _overPassGeographicMapCellPositionArray = null
    _id = null
        _tileSetImage = NullImage.NULL_IMAGE
        _miniTileSetImage = NullImage.NULL_IMAGE
        _cellWidth = 0
        _cellHeight = 0
        _miniCellWidth = 0
        _miniCellHeight = 0
        _mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
        _cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY
        _NO_OVER_PASSES_ARRAY = List.filled(0, null)
        _overPassGeographicMapCellPositionArray = _NO_OVER_PASSES_ARRAY
        
  }
    

    construct new(id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray) {
    super()
    initFields_RaceTrackData()
        _id = id
        _cellWidth = cellWidth
        _cellHeight = cellHeight
        _miniCellWidth = miniCellWidth
        _miniCellHeight = miniCellHeight
        _mapArray = mapArray
        _cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
    }
    

    setMapArray(mapArray) {
        _mapArray = mapArray
    }
    

    getMapArray() {
        return _mapArray
    }
    

    setCellTypeIdToGeographicMapCellTypeArray(cellTypeIdToGeographicMapCellTypeArray) {
        _cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
    }
    

    getCellTypeIdToGeographicMapCellTypeArray() {
        return _cellTypeIdToGeographicMapCellTypeArray
    }
    

    setCellWidth(cellWidth) {
        _cellWidth = cellWidth
    }
    

    getCellWidth() {
        return _cellWidth
    }
    

    setCellHeight(cellHeight) {
        _cellHeight = cellHeight
    }
    

    getCellHeight() {
        return _cellHeight
    }
    

    getOverPassGeographicMapCellPositionArray() {
        return _overPassGeographicMapCellPositionArray
    }
    

    setOverPassGeographicMapCellPositionArray(overPassGeographicMapCellPositionArray) {
        _overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray
    }
    

    getTileSetImage() {
        return _tileSetImage
    }
    

    setTileSetImage(tileSetImage) {
        _tileSetImage = tileSetImage
    }
    

    getMiniTileSetImage() {
        return _miniTileSetImage
    }
    

    setMiniTileSetImage(miniTileSetImage) {
        _miniTileSetImage = miniTileSetImage
    }
    

    getMiniCellWidth() {
        return _miniCellWidth
    }
    

    setMiniCellWidth(miniCellWidth) {
        _miniCellWidth = miniCellWidth
    }
    

    getMiniCellHeight() {
        return _miniCellHeight
    }
    

    setMiniCellHeight(miniCellHeight) {
        _miniCellHeight = miniCellHeight
    }
    

    setId(id) {
        _id = id
    }
    

    getId() {
        return _id
    }
}

import "../../../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../../java/lang/Integer" for Integer

