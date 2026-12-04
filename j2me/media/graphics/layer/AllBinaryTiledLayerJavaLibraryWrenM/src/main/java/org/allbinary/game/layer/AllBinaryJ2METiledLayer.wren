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
import "./AllBinaryTiledLayer" for AllBinaryTiledLayer

class AllBinaryJ2METiledLayer is AllBinaryTiledLayer {
  tiledLayerP { _tiledLayerP }
  tiledLayerP=(value) { _tiledLayerP = value }
  debugColor { _debugColor }
  debugColor=(value) { _debugColor = value }
  font2 { _font2 }
  font2=(value) { _font2 = value }

  initFields_AllBinaryJ2METiledLayer() {
    _tiledLayerP = null
    _debugColor = 0
    _font2 = null
        
        
        _font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4)
  }
    

    construct new(dataId, tiledLayer, mapTwoDArray, debugColor) {
        super(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight())
        initFields_AllBinaryJ2METiledLayer()
        _tiledLayerP = tiledLayer
        _debugColor = debugColor
        this.setCells(mapTwoDArray)
    }
    

    paint(graphics) {
        _tiledLayerP.paint(graphics)
    }
    

    paintDebug(graphics) {
        var font = graphics.getFont()
        graphics.setFont(_font2)
        graphics.setColor(_debugColor)
        var x = _tiledLayerP.getX()
        var y = _tiledLayerP.getY()
        var firstColumn = 0
        var firstRow = 0
        var totalColumns = _tiledLayerP.getColumns()
        var totalRows = _tiledLayerP.getRows()
        var x0 = x
        var tile = 0
        var tileHeight = _tiledLayerP.getCellHeight()
        var tileWidth = _tiledLayerP.getCellWidth()
        var commonSeps = CommonSeps.getInstance()
        var stringMaker = StringMaker.new()
        if (true) {
            var rowIndex = firstRow
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    rowIndex = JR.i32(rowIndex + 1)
                    y = JR.i32(y + tileHeight)
                }
                jfirst = false
                if (!((rowIndex < totalRows))) break
            x = x0
            if (true) {
                var columnIndex = firstColumn
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        columnIndex = JR.i32(columnIndex + 1)
                        x = JR.i32(x + tileWidth)
                    }
                    jfirst = false
                    if (!((columnIndex < totalColumns))) break
                tile = _tiledLayerP.getCell(columnIndex, rowIndex)
                if ((tile < 0)) {
                    tile = _tiledLayerP.getAnimatedTile(tile)
                }
                if ((tile == 0)) {
                    continue
                }
                tile = JR.i32(tile - 1)
                stringMaker.delete(0, stringMaker.length())
                graphics.drawString(stringMaker.appendint(columnIndex).append(commonSeps.COMMA).appendint(rowIndex).append(commonSeps.COLON).appendint(tile).toString(), JR.i32(x + 5), JR.i32(y + 10), 0)
                }
            }
            }
        }
        graphics.setFont(font)
    }
    

    moveDXY(dx, dy) {
        _tiledLayerP.move(dx, dy)
        super.moveDXY(-dx, -dy)
    }
    

    setPosition(x, y, z) {
        _tiledLayerP.setPosition(x, y)
        super.setPosition(-x, -y, z)
    }
    

    getTiledLayer() {
        return _tiledLayerP
    }
    

    getCellWidth() {
        return _tiledLayerP.getCellWidth()
    }
    

    getCellHeight() {
        return _tiledLayerP.getCellHeight()
    }
    

    getCell(col, row) {
        return _tiledLayerP.getCell(col, row)
    }
    

    getColumns() {
        return _tiledLayerP.getColumns()
    }
    

    getRows() {
        return _tiledLayerP.getRows()
    }
    

    setCell(col, row, index) {
        _tiledLayerP.setCell(col, row, index)
    }
    

    getAnimatedTile(animationTileIndex) {
        return _tiledLayerP.getAnimatedTile(animationTileIndex)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/game/TiledLayer" for TiledLayer
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../java/lang/Integer" for Integer

