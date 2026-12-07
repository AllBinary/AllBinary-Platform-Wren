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
// package org.allbinary.graphics

import "../../../allbinary_java" for JObject, JException, JR

class GPoint is JObject {
  javaClassName { "org.allbinary.graphics.GPoint" }

    static POINT_LABEL { "Point: " }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  z { _z }
  z=(value) { _z = value }

  initZeroes_GPoint() {
    _x = 0
    _y = 0
    _z = 0
  }
  initFields_GPoint() {
        
        
        
  }
    

    static getInstance(point) {
        return GPoint.new(point.getX(), point.getY(), point.getZ())
    }
    
    construct new(x, y, z) {
    initZeroes_GPoint()
        super()
        initFields_GPoint()
        _x = x
        _y = y
        _z = z
    }
    

    getX() {
        return _x
    }
    

    getY() {
        return _y
    }
    

    getZ() {
        return _z
    }
    

    getRawX() {
        return _x
    }
    

    getRawY() {
        return _y
    }
    

    getRawZ() {
        return _z
    }
    

    toString() {
        return GPoint.toStringStatic(this.getX(), this.getY(), this.getZ())
    }
    

    static toStringStatic(x, y, z) {
        var stringBuffer = StringMaker.new()
        var positionStrings = PositionStrings.getInstance()
        stringBuffer.append(GPoint.POINT_LABEL)
        stringBuffer.append(positionStrings.X_LABEL)
        stringBuffer.appendint(x)
        stringBuffer.append(CommonSeps.getInstance().SPACE)
        stringBuffer.append(positionStrings.Y_LABEL)
        stringBuffer.appendint(y)
        stringBuffer.append(CommonSeps.getInstance().SPACE)
        stringBuffer.append(positionStrings.Z_LABEL)
        stringBuffer.appendint(z)
        return JR.objectString(stringBuffer)
    }
}

import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../org/allbinary/string/CommonSeps" for CommonSeps

