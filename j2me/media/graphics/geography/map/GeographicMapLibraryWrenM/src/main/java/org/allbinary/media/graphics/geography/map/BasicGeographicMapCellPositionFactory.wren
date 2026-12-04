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

class BasicGeographicMapCellPositionFactory is JObject {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  geographicMapCellPositionArray { _geographicMapCellPositionArray }
  geographicMapCellPositionArray=(value) { _geographicMapCellPositionArray = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  geographicMapCellPositionFactoryInterface { _geographicMapCellPositionFactoryInterface }
  geographicMapCellPositionFactoryInterface=(value) { _geographicMapCellPositionFactoryInterface = value }
  columns { _columns }
  columns=(value) { _columns = value }
  rows { _rows }
  rows=(value) { _rows = value }
  tiledLayer { _tiledLayer }
  tiledLayer=(value) { _tiledLayer = value }

  initFields_BasicGeographicMapCellPositionFactory() {
    _logUtil = null
    _geographicMapCellPositionArray = null
    _geographicMapInterface = null
    _geographicMapCellPositionFactoryInterface = null
    _columns = 0
    _rows = 0
    _tiledLayer = null
        _logUtil = LogUtil.getInstance()
        
        
        
        
        
        
  }
    

    construct new(geographicMapInterface) {
    super()
    initFields_BasicGeographicMapCellPositionFactory()
        _geographicMapInterface = geographicMapInterface
        _geographicMapCellPositionFactoryInterface = _geographicMapInterface.getGeographicMapCellPositionFactoryInterface()
        _tiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        _columns = _tiledLayer.getColumns()
        _rows = _tiledLayer.getRows()
        _geographicMapCellPositionArray = JR.listOf(_rows, Fn.new { List.filled(_columns, null) })
        this.init()
    }
    

    init() {
        var tiledLayer = _tiledLayer
        var columns = this.getColumns()
        var rows = this.getRows()
        var width = tiledLayer.getCellWidth()
        var height = tiledLayer.getCellHeight()
        if (true) {
            var column = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    column = JR.i32(column + 1)
                }
                jfirst = false
                if (!((column < columns))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < rows))) break
                this.createInstance(column, row, width, height)
                }
            }
            }
        }
    }
    

    visit(geographicMapCelPositionFactoryInitVisitorInterface) {
        var tiledLayer = _tiledLayer
        var columns = this.getColumns()
        var rows = this.getRows()
        var jerror0 = Fiber.new {
            var cellPosition = null
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < columns))) break
                if (true) {
                    var row = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 1)
                        }
                        jfirst = false
                        if (!((row < rows))) break
                    cellPosition = this.getAt(column, row)
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition)
                    }
                }
                }
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonSeps = CommonSeps.getInstance()
            _logUtil.put(StringMaker.new().append(commonSeps.BRACKET_OPEN).appendint(rows).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(columns).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
            Fiber.abort(e)
        }
    }
    

    getAt(i_column, i_row) {
        return _geographicMapCellPositionArray[i_row][i_column]
    }
    

    getInstance(anotherMapGeographicMapCellPosition) {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow())
    }
    

    createInstance(i_column, i_row, width, height) {
        var cellPositionCanBeNull = _geographicMapCellPositionArray[i_row][i_column]
        if ((cellPositionCanBeNull == null)) {
            cellPositionCanBeNull = _geographicMapCellPositionFactoryInterface.getInstance(_geographicMapInterface, i_column, i_row, _columns, _rows, width, height)
            _geographicMapCellPositionArray[i_row][i_column] = cellPositionCanBeNull
        }
        return cellPositionCanBeNull
    }
    

    getColumns() {
        return _columns
    }
    

    getRows() {
        return _rows
    }
}

import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./BasicGeographicMap" for BasicGeographicMap
import "./GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "./GeographicMapCellPositionFactoryInitVisitorInterface" for GeographicMapCellPositionFactoryInitVisitorInterface

