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
// package org.allbinary.math

import "../../../allbinary_java" for JObject, JException, JR

class AngleIncrementInfo is JObject {
  javaClassName { "org.allbinary.math.AngleIncrementInfo" }

    static INCREMENT { "Inc: " }
  angleIncrement { _angleIncrement }
  angleIncrement=(value) { _angleIncrement = value }
  DOWN_FRAME { _DOWN_FRAME }
  DOWN_FRAME=(value) { _DOWN_FRAME = value }
  UP_FRAME { _UP_FRAME }
  UP_FRAME=(value) { _UP_FRAME = value }
  LEFT_FRAME { _LEFT_FRAME }
  LEFT_FRAME=(value) { _LEFT_FRAME = value }
  RIGHT_FRAME { _RIGHT_FRAME }
  RIGHT_FRAME=(value) { _RIGHT_FRAME = value }
  frameUtil { _frameUtil }
  frameUtil=(value) { _frameUtil = value }

  initZeroes_AngleIncrementInfo() {
    _angleIncrement = 0
    _DOWN_FRAME = null
    _UP_FRAME = null
    _LEFT_FRAME = null
    _RIGHT_FRAME = null
    _frameUtil = null
  }
  initFields_AngleIncrementInfo() {
        
        
        
        
        
        _frameUtil = FrameUtil.getInstance()
  }
    
    construct new(angleIncrement) {
    initZeroes_AngleIncrementInfo()
        super()
        initFields_AngleIncrementInfo()
        _angleIncrement = angleIncrement
        var angleFactory = AngleFactory.getInstance()
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _DOWN_FRAME = smallIntegerSingletonFactory.getAt(JR.idiv(angleFactory.DOWN.getValue(), _angleIncrement))
        _UP_FRAME = smallIntegerSingletonFactory.getAt(JR.i32(angleFactory.UP.getValue()))
        _LEFT_FRAME = smallIntegerSingletonFactory.getAt(JR.idiv(angleFactory.LEFT.getValue(), _angleIncrement))
        _RIGHT_FRAME = smallIntegerSingletonFactory.getAt(JR.idiv(angleFactory.RIGHT.getValue(), _angleIncrement))
    }
    

    getFrameAngle(frame) {
        return _frameUtil.getFrameAngle(frame, JR.i32(_angleIncrement))
    }
    

    getAngleIncrement() {
        return _angleIncrement
    }
    

    toString() {
        return JR.objectString(StringMaker.new().append(AngleIncrementInfo.INCREMENT).appendshort(_angleIncrement))
    }
    

    getClosestGeneralDirection(angle) {
        var closestDirection = SmallIntegerSingletonFactory.getInstance().getAt(360)
        if (((JR.intValue(_UP_FRAME) - angle) < (JR.intValue(closestDirection) - angle))) {
            closestDirection = _UP_FRAME
        }
        if (((JR.intValue(_DOWN_FRAME) - angle) < (JR.intValue(closestDirection) - angle))) {
            closestDirection = _DOWN_FRAME
        }
        if (((JR.intValue(_LEFT_FRAME) - angle) < (JR.intValue(closestDirection) - angle))) {
            closestDirection = _LEFT_FRAME
        }
        if (((JR.intValue(_RIGHT_FRAME) - angle) < (JR.intValue(closestDirection) - angle))) {
            closestDirection = _RIGHT_FRAME
        }
        return JR.intValue(closestDirection)
    }
}

import "../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./AngleFactory" for AngleFactory
import "./FrameUtil" for FrameUtil

