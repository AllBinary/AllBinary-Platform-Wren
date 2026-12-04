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

class SimpleGeographicMap is JObject {
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  id { _id }
  id=(value) { _id = value }
  name { _name }
  name=(value) { _name = value }
  cellTypeIdToGeographicMapCellType { _cellTypeIdToGeographicMapCellType }
  cellTypeIdToGeographicMapCellType=(value) { _cellTypeIdToGeographicMapCellType = value }
  tiledLayer { _tiledLayer }
  tiledLayer=(value) { _tiledLayer = value }
  foregroundBasicColor { _foregroundBasicColor }
  foregroundBasicColor=(value) { _foregroundBasicColor = value }
  backgroundBasicColor { _backgroundBasicColor }
  backgroundBasicColor=(value) { _backgroundBasicColor = value }
  geographicMapCellTypeFactory { _geographicMapCellTypeFactory }
  geographicMapCellTypeFactory=(value) { _geographicMapCellTypeFactory = value }

  initFields_SimpleGeographicMap() {
    _commonStrings = null
    _id = null
    _name = null
    _cellTypeIdToGeographicMapCellType = null
    _tiledLayer = null
    _foregroundBasicColor = null
    _backgroundBasicColor = null
    _geographicMapCellTypeFactory = null
        _commonStrings = CommonStrings.getInstance()
        
        
        
        
        _foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
        _backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
        _geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
  }
    

    construct new(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) {
    super()
    initFields_SimpleGeographicMap()
        _id = id
        _name = name
        _cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
        _tiledLayer = tiledLayer
        this.setBackgroundBasicColor(backgroundBasicColor)
        this.setForegroundBasicColor(foregroundBasicColor)
    }
    

    getId() {
        return _id
    }
    

    getName() {
        return _name
    }
    

    reset() {
    }
    

    getAllBinaryTiledLayer() {
        return _tiledLayer
    }
    

    getCellTypeAt(cellPosition) {
        var i_column = cellPosition.getColumn()
        var i_row = cellPosition.getRow()
        var cellTypeId = _tiledLayer.getCell(i_column, i_row)
        if ((cellTypeId < 0)) {
            cellTypeId = _tiledLayer.getAnimatedTile(cellTypeId)
        }
        return _geographicMapCellTypeFactory.get(_cellTypeIdToGeographicMapCellType[cellTypeId])
    }
    

    getCellTypeFromMapCellTypeInt(cellTypeId) {
        return _cellTypeIdToGeographicMapCellType[cellTypeId]
    }
    

    getForegroundBasicColor() {
        return _foregroundBasicColor
    }
    

    setForegroundBasicColor(foregroundBasicColor) {
        _foregroundBasicColor = foregroundBasicColor
    }
    

    getBackgroundBasicColor() {
        return _backgroundBasicColor
    }
    

    setBackgroundBasicColor(backgroundBasicColor) {
        _backgroundBasicColor = backgroundBasicColor
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../java/lang/Integer" for Integer
import "./GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "./GeographicMapCellType" for GeographicMapCellType
import "./GeographicMapCellPosition" for GeographicMapCellPosition

