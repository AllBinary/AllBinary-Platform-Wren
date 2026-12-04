/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/animation/Animation" for Animation

class RTSLayerTextAnimation is Animation {
  image { _image }
  image=(value) { _image = value }
  text { _text }
  text=(value) { _text = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }

  initFields_RTSLayerTextAnimation() {
    _image = null
    _text = null
    _myFontProcessor = null
    _fontHeight = 0
        
        
        _myFontProcessor = UpdateMyFontProcessor.new(this)
        _fontHeight = 0
  }
    

    construct new(text, image) {
    super()
    initFields_RTSLayerTextAnimation()
        _text = text
        _image = image
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        _fontHeight = font.getHeight()
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    paintXY(graphics, x, y) {
        _myFontProcessor.process(graphics)
        super.paintXY(graphics, x, y)
        var adjustedCostY = (_image.getHeight() - _fontHeight)
        graphics.drawString(_text, x, JR.i32(y + adjustedCostY), 0)
    }
}

import "../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor

