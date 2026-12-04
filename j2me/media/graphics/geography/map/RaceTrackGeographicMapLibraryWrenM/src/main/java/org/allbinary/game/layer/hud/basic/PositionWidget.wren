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

//super.paint(graphics, positionString, currentPostString, offset2, offset);
class PositionWidget is BasicHud {
  position { _position }
  position=(value) { _position = value }
  positionString { _positionString }
  positionString=(value) { _positionString = value }

  initFields_PositionWidget() {
    _position = 0
    _positionString = null
        _position = 0
        _positionString = StringUtil.getInstance().EMPTY_STRING
  }
    

    construct new(position, location, direction, basicColor) {
        super(location, direction, 2, basicColor)
        initFields_PositionWidget()
        this.updateMaxHeight = 10
        this.updateMaxWidth = 40
    }
    

    get() {
        return _position
    }
    

    set(position) {
        _position = position
        _positionString = PositionWidget.toString(this.get())
    }
    

    paint(graphics) {
        super.paintString(graphics, _positionString)
    }
    

    static toString(position) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(JR.str(position))
        if ((position == 1)) {
            stringBuffer.append("st")
        } else if ((position == 2)) {
            stringBuffer.append("nd")
        } else if ((position == 3)) {
            stringBuffer.append("rd")
        } else {
            stringBuffer.append("th")
        }
        return stringBuffer.toString()
    }
}

import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../java/lang/Integer" for Integer

