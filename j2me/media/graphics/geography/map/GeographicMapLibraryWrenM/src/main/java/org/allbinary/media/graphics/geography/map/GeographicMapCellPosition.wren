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

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/graphics/CellPosition" for CellPosition

class GeographicMapCellPosition is CellPosition {
  point { _point }
  point=(value) { _point = value }
  midPoint { _midPoint }
  midPoint=(value) { _midPoint = value }

  initFields_GeographicMapCellPosition() {
    _point = null
    _midPoint = null
        
        
  }
    

    construct new(column, row, columns, rows, width, height) {
        super(column, row, columns, rows)
        initFields_GeographicMapCellPosition()
        var x = (this.getColumn() * width)
        var y = (this.getRow() * height)
        var pointFactory = PointFactory.getInstance()
        _point = pointFactory.createXY(x, y)
        _midPoint = pointFactory.createXY(JR.i32(x + (JR.shr(width, 1))), JR.i32(y + (JR.shr(height, 1))))
    }
    

    getPoint() {
        return _point
    }
    

    getMidPoint() {
        return _midPoint
    }
    

    setMidPoint(midPoint) {
        _midPoint = midPoint
    }
}

import "../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory

