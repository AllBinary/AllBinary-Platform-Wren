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
// package org.allbinary.game.paint

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/graphics/paint/Paintable" for Paintable

//SwtToJ2ME
class FullScreenPaintable is Paintable {
  displayInfo { _displayInfo }
  displayInfo=(value) { _displayInfo = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  FULLSCREEN_TEXT { _FULLSCREEN_TEXT }
  FULLSCREEN_TEXT=(value) { _FULLSCREEN_TEXT = value }
  anchor { _anchor }
  anchor=(value) { _anchor = value }
  Y { _Y }
  Y=(value) { _Y = value }
  beginWidth { _beginWidth }
  beginWidth=(value) { _beginWidth = value }

  initFields_FullScreenPaintable() {
    _displayInfo = null
    _myFontProcessor = null
    _FULLSCREEN_TEXT = null
    _anchor = 0
    _Y = 0
    _beginWidth = 0
        _displayInfo = DisplayInfoSingleton.getInstance()
        _myFontProcessor = UpdateMyFontProcessor.new(this)
        _FULLSCREEN_TEXT = "F11 - Toggle Fullscreen"
        _anchor = Anchor.TOP_LEFT
        _Y = 0
        _beginWidth = 0
  }
    

    static getInstance() {
        return FullScreenPaintable.new()
    }
    

    construct new() {
    super()
    initFields_FullScreenPaintable()
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        _Y = (4 * font.getHeight())
        _beginWidth = (JR.shr(font.stringWidth(_FULLSCREEN_TEXT), 1))
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    paint(graphics) {
        _myFontProcessor.process(graphics)
        var halfWidth = _displayInfo.getLastHalfWidth()
        var height = _displayInfo.getLastHeight()
        graphics.drawString(_FULLSCREEN_TEXT, JR.i32(halfWidth - _beginWidth), JR.i32(height - _Y), _anchor)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/graphics/Anchor" for Anchor
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor

