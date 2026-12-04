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
// package org.allbinary.game.layer.hud.basic

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/game/graphics/hud/BasicHud" for BasicHud

class VelocityWidget is BasicHud {
  KILOMETERS_PER_HOUR_STR { _KILOMETERS_PER_HOUR_STR }
  KILOMETERS_PER_HOUR_STR=(value) { _KILOMETERS_PER_HOUR_STR = value }
  totalChars { _totalChars }
  totalChars=(value) { _totalChars = value }
  velocity { _velocity }
  velocity=(value) { _velocity = value }
  maxVelocity { _maxVelocity }
  maxVelocity=(value) { _maxVelocity = value }
  string { _string }
  string=(value) { _string = value }
  totalDigits { _totalDigits }
  totalDigits=(value) { _totalDigits = value }
  powerOfTenVelocity { _powerOfTenVelocity }
  powerOfTenVelocity=(value) { _powerOfTenVelocity = value }
  primitiveLongUtil { _primitiveLongUtil }
  primitiveLongUtil=(value) { _primitiveLongUtil = value }
  offset { _offset }
  offset=(value) { _offset = value }
  offset2 { _offset2 }
  offset2=(value) { _offset2 = value }

  initFields_VelocityWidget() {
    _KILOMETERS_PER_HOUR_STR = null
    _totalChars = 0
    _velocity = 0
    _maxVelocity = 0
    _string = null
    _totalDigits = 0
    _powerOfTenVelocity = 0
    _primitiveLongUtil = null
    _offset = 0
    _offset2 = 0
        _KILOMETERS_PER_HOUR_STR = [" ".bytes[0], "k".bytes[0], "m".bytes[0], "/".bytes[0], "h".bytes[0]]
        _totalChars = _KILOMETERS_PER_HOUR_STR.count
        
        
        _string = PrimitiveLongSingleton.getInstance().ZERO
        _totalDigits = 1
        
        
        _offset = 0
        _offset2 = 0
  }
    

    construct new(powerOfTenVelocity, location, direction, basicColor) {
        super(location, direction, 2, basicColor)
        initFields_VelocityWidget()
        _powerOfTenVelocity = powerOfTenVelocity
        _maxVelocity = powerOfTenVelocity
        _velocity = 0
        _primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity)
        this.updateMaxHeight = 14
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        this.updateMaxWidth = (font.getSize() * (((5 + MathUtil.getInstance().getTotalDigits(_powerOfTenVelocity)) + 1)))
        super.updateMeasurement(graphics)
        _offset = (MyFontProcessor.defaultStringWidth(font, _primitiveLongUtil.getMaxDigits()) + MyFontProcessor.defaultStringWidth(font, 2))
        _offset2 = ((_offset - MyFontProcessor.defaultStringWidth(font, _totalDigits)) - MyFontProcessor.defaultStringWidth(font, 2))
    }
    

    get() {
        return _velocity
    }
    

    add(value) {
        this.set(JR.i32(_velocity + value))
    }
    

    set(value) {
        var lastVelocity = _velocity
        _velocity = value
        if ((_velocity > _maxVelocity)) {
            _velocity = 0
        }
        if ((lastVelocity != _velocity)) {
            _string = _primitiveLongUtil.getCharArray(JR.i32(_velocity * 18))
            if (OpenGLFeatureUtil.getInstance().isAnyThreed()) {
                _totalDigits = (_primitiveLongUtil.getCurrentTotalDigits() + 1)
            } else {
                _totalDigits = _primitiveLongUtil.getCurrentTotalDigits()
            }
            this.myFontProcessor = this.updateMyFontProcessor
        }
    }
    

    reduce(value) {
        this.set(JR.i32(_velocity - value))
    }
    

    paint(graphics) {
        super.paintDXY(graphics, _string, 0, _totalDigits, _KILOMETERS_PER_HOUR_STR, 0, _totalChars, _offset2, _offset)
    }
}

import "../../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" for OpenGLFeatureUtil
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../../org/allbinary/logic/math/MathUtil" for MathUtil
import "../../../../../../org/allbinary/logic/math/PrimitiveLongSingleton" for PrimitiveLongSingleton
import "../../../../../../org/allbinary/logic/math/PrimitiveLongUtil" for PrimitiveLongUtil

