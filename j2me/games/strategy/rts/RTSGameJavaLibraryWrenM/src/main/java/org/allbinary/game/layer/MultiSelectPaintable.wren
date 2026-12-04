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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "./SelectionHudPaintable" for SelectionHudPaintable

class MultiSelectPaintable is SelectionHudPaintable {
  rootNameList { _rootNameList }
  rootNameList=(value) { _rootNameList = value }
  totalCharArray { _totalCharArray }
  totalCharArray=(value) { _totalCharArray = value }
  rootNamesString { _rootNamesString }
  rootNamesString=(value) { _rootNamesString = value }
  TOTAL { _TOTAL }
  TOTAL=(value) { _TOTAL = value }
  backgroundColor { _backgroundColor }
  backgroundColor=(value) { _backgroundColor = value }
  totalWidth { _totalWidth }
  totalWidth=(value) { _totalWidth = value }
  textLine2Y { _textLine2Y }
  textLine2Y=(value) { _textLine2Y = value }

  initFields_MultiSelectPaintable() {
    _rootNameList = null
    _totalCharArray = null
    _rootNamesString = null
    _TOTAL = null
    _backgroundColor = 0
    _totalWidth = 0
    _textLine2Y = 0
        _rootNameList = BasicArrayListD.new()
        _totalCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY
        _rootNamesString = StringUtil.getInstance().EMPTY_STRING
        _TOTAL = "Total Selected: "
        _backgroundColor = BasicColorFactory.getInstance().GREY.intValue()
        _totalWidth = 0
        _textLine2Y = 0
  }
    

    construct new() {
    super()
    initFields_MultiSelectPaintable()
    }
    

    updateMeasurement(graphics) {
        super.updateMeasurement(graphics)
        var font = graphics.getFont()
        _totalWidth = font.stringWidth(_TOTAL)
        _textLine2Y = ((this.y + font.getHeight()))
    }
    

    update(list) {
        this.clear()
        var size = list.size()
        _totalCharArray = this.getPrimitiveLongUtil().getCharArray(size)
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rtsLayer = list.get(index)
            if (!_rootNameList.contains(rtsLayer.getRootName())) {
                _rootNameList.add(rtsLayer.getRootName())
            }
            }
        }
        var COMMA_SEP = CommonSeps.getInstance().COMMA_SEP
        var stringBuffer = StringMaker.new()
        if (true) {
            var index = JR.i32(_rootNameList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rootName = _rootNameList.get(index)
            stringBuffer.append(rootName)
            if ((index != 0)) {
                stringBuffer.append(COMMA_SEP)
            }
            }
        }
        _rootNamesString = stringBuffer.toString()
    }
    

    clear() {
        _rootNameList.clear()
    }
    

    paint(graphics) {
        graphics.setColor(_backgroundColor)
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight())
        graphics.setColor(this.getColor())
        graphics.drawString(_TOTAL, this.textX, this.y, 0)
        graphics.drawChars(_totalCharArray, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), (this.textX + _totalWidth), this.y, 0)
        graphics.drawString(_rootNamesString, this.textX, _textLine2Y, 0)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./RTSLayer" for RTSLayer

