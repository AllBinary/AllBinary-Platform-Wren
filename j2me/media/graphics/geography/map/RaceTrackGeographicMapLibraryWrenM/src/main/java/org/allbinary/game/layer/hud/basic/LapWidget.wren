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

class LapWidget is BasicHud {
  LAP_STR { _LAP_STR }
  LAP_STR=(value) { _LAP_STR = value }
  OF_STR { _OF_STR }
  OF_STR=(value) { _OF_STR = value }
  string { _string }
  string=(value) { _string = value }

  initFields_LapWidget() {
    _LAP_STR = null
    _OF_STR = null
    _string = null
        _LAP_STR = "Lap "
        _OF_STR = " of "
        _string = StringUtil.getInstance().EMPTY_STRING
  }
    

    construct new(location, direction, basicColor) {
        super(location, direction, 2, basicColor)
        initFields_LapWidget()
        this.updateMaxHeight = 15
        this.updateMaxWidth = 40
    }
    

    update(lapInfo) {
        var stringBuffer = StringMaker.new()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(_LAP_STR)
        stringBuffer.appendint(JR.i32(lapInfo.getCurrentLap()))
        stringBuffer.append(_OF_STR)
        stringBuffer.appendint(JR.i32(lapInfo.getTotalLaps()))
        _string = stringBuffer.toString()
    }
    

    paint(graphics) {
        super.paintString(graphics, _string)
    }
}

import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/game/layer/hud/LapInfo" for LapInfo
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor

