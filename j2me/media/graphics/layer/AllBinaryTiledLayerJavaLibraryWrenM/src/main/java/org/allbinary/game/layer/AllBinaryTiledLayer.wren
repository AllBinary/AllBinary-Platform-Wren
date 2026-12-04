/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/layer/Layer" for Layer

class AllBinaryTiledLayer is Layer {
  cellWidth { _cellWidth }
  cellWidth=(value) { _cellWidth = value }
  cellHeight { _cellHeight }
  cellHeight=(value) { _cellHeight = value }
  halfWidth { _halfWidth }
  halfWidth=(value) { _halfWidth = value }
  halfHeight { _halfHeight }
  halfHeight=(value) { _halfHeight = value }
  halfCellWidth { _halfCellWidth }
  halfCellWidth=(value) { _halfCellWidth = value }
  halfCellHeight { _halfCellHeight }
  halfCellHeight=(value) { _halfCellHeight = value }
  dataId { _dataId }
  dataId=(value) { _dataId = value }

  initFields_AllBinaryTiledLayer() {
    _cellWidth = 0
    _cellHeight = 0
    _halfWidth = 0
    _halfHeight = 0
    _halfCellWidth = 0
    _halfCellHeight = 0
    _dataId = null
        
        
        
        
        
        
        
  }
    

    construct new(dataId, width, height, cellWidth, cellHeight) {
        super(0, 0)
        initFields_AllBinaryTiledLayer()
        _dataId = dataId
        this.setLayerWidth(width)
        this.setLayerHeight(height)
        super.setPosition(0, 0, 0)
        _cellWidth = cellWidth
        _cellHeight = cellHeight
        _halfWidth = (JR.shr(this.getWidth(), 1))
        _halfHeight = (JR.shr(this.getHeight(), 1))
        _halfCellWidth = (JR.shr(cellWidth, 1))
        _halfCellHeight = (JR.shr(cellHeight, 1))
    }
    

    setCells(mapTwoDArray) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Start: r: ")
        stringBuffer.appendint(mapTwoDArray.count)
        stringBuffer.append(" c: ")
        stringBuffer.appendint(mapTwoDArray[0].count)
        stringBuffer.append(" rows: ")
        stringBuffer.appendint(this.getRows())
        stringBuffer.append(" columns: ")
        stringBuffer.appendint(this.getColumns())
        this.logUtil.putF(stringBuffer.toString(), this, "setCells")
        var rows = this.getRows()
        var columns = this.getColumns()
        if (true) {
            var col = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    col = JR.i32(col + 1)
                }
                jfirst = false
                if (!((col < columns))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < rows))) break
                this.setCell(col, row, mapTwoDArray[row][col])
                }
            }
            }
        }
    }
    

    updateCells(mapTwoDArray, fromTileId, toTileId) {
        var rows = this.getRows()
        var columns = this.getColumns()
        if (true) {
            var col = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    col = JR.i32(col + 1)
                }
                jfirst = false
                if (!((col < columns))) break
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < rows))) break
                if ((fromTileId == mapTwoDArray[row][col])) {
                    mapTwoDArray[row][col] = toTileId
                    this.setCell(col, row, mapTwoDArray[row][col])
                }
                }
            }
            }
        }
    }
    

    getName() {
        return JR.className(this)
    }
    

    paint(graphics) {
    }
    

    paintThreed(graphics) {
    }
    

    getX2() {
        return (this.x + this.getWidth())
    }
    

    getY2() {
        return (this.y + this.getHeight())
    }
    

    getZ2() {
        return JR.i32(((this.z + this.getDepth())))
    }
    

    getCellWidth() {
        return _cellWidth
    }
    

    getCellHeight() {
        return _cellHeight
    }
    

    getCell(col, row) {
        return -1
    }
    

    getColumns() {
        return -1
    }
    

    getRows() {
        return -1
    }
    

    setCell(col, row, tileIndex) {
    }
    

    getHalfWidth() {
        return _halfWidth
    }
    

    getHalfHeight() {
        return _halfHeight
    }
    

    getDataId() {
        return _dataId
    }
    

    getHalfCellWidth() {
        return _halfCellWidth
    }
    

    getHalfCellHeight() {
        return _halfCellHeight
    }
    

    isOnTileLayer(column, row) {
        if (((((this.getColumns() > column) && (this.getRows() > row)) && (row >= 0)) && (column >= 0))) {
            return true
        } else {
            return false
        }
    }
    

    getAnimatedTile(animationTileIndex) {
        return animationTileIndex
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/graphics/paint/PaintableInterface" for PaintableInterface
import "../../../../org/allbinary/layer/NamedInterface" for NamedInterface
import "../../../../java/lang/Integer" for Integer

