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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/graphics/form/item/ABCustomImageItem" for ABCustomImageItem

class TechnologyRTSInterfaceImageItem is ABCustomImageItem {
  rtsInterface { _rtsInterface }
  rtsInterface=(value) { _rtsInterface = value }
  primitiveLongUtil { _primitiveLongUtil }
  primitiveLongUtil=(value) { _primitiveLongUtil = value }
  LEVEL { _LEVEL }
  LEVEL=(value) { _LEVEL = value }
  COST { _COST }
  COST=(value) { _COST = value }
  DOLLAR { _DOLLAR }
  DOLLAR=(value) { _DOLLAR = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  costString { _costString }
  costString=(value) { _costString = value }
  costLength { _costLength }
  costLength=(value) { _costLength = value }
  levelString { _levelString }
  levelString=(value) { _levelString = value }
  levelLength { _levelLength }
  levelLength=(value) { _levelLength = value }
  adjustedCostLabelY { _adjustedCostLabelY }
  adjustedCostLabelY=(value) { _adjustedCostLabelY = value }
  adjustedCostX { _adjustedCostX }
  adjustedCostX=(value) { _adjustedCostX = value }
  adjustedCostY { _adjustedCostY }
  adjustedCostY=(value) { _adjustedCostY = value }
  adjustedLevelX { _adjustedLevelX }
  adjustedLevelX=(value) { _adjustedLevelX = value }
  adjustedLevelY { _adjustedLevelY }
  adjustedLevelY=(value) { _adjustedLevelY = value }

  initFields_TechnologyRTSInterfaceImageItem() {
    _rtsInterface = null
    _primitiveLongUtil = null
    _LEVEL = null
    _COST = null
    _DOLLAR = null
    _myFontProcessor = null
    _costString = null
    _costLength = 0
    _levelString = null
    _levelLength = 0
    _adjustedCostLabelY = 0
    _adjustedCostX = 0
    _adjustedCostY = 0
    _adjustedLevelX = 0
    _adjustedLevelY = 0
        
        _primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
        _LEVEL = "Level"
        _COST = "Cost"
        _DOLLAR = "$"
        _myFontProcessor = UpdateMyFontProcessor.new(this)
        _costString = CharArrayFactory.getInstance().getZeroCharArray()
        _costLength = 0
        _levelString = CharArrayFactory.getInstance().getZeroCharArray()
        _levelLength = 0
        _adjustedCostLabelY = 0
        _adjustedCostX = 0
        _adjustedCostY = 0
        _adjustedLevelX = 0
        _adjustedLevelY = 0
  }
    

    construct new(label, img, layout, altText, basicColor, rtsInterface) {
        super(label, img, layout, altText, basicColor, 0)
        initFields_TechnologyRTSInterfaceImageItem()
        _rtsInterface = rtsInterface
        this.update()
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        var fontHeight = font.getHeight()
        var imageHeight = 0
        var image = this.getImage()
        if ((image != NullImage.NULL_IMAGE)) {
            imageHeight = image.getHeight()
        }
        _adjustedCostLabelY = ((-this.yOffset + imageHeight) - (JR.i32(3 * fontHeight)))
        _adjustedCostY = ((-this.yOffset + imageHeight) - (JR.i32(2 * fontHeight)))
        _adjustedCostX = JR.i32(2 + (JR.i32(JR.length(_DOLLAR) * (JR.i32(fontHeight - 1)))))
        _adjustedLevelY = ((-this.yOffset + imageHeight) - fontHeight)
        _adjustedLevelX = JR.i32(2 + (JR.i32(JR.length(_LEVEL) * (JR.i32(fontHeight - 1)))))
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    getRtsInterface() {
        return _rtsInterface
    }
    

    update() {
        _costString = _primitiveLongUtil.getCharArray(this.getRtsInterface().getUpgradeCost())
        _levelString = _primitiveLongUtil.getCharArray(this.getRtsInterface().getLevel())
    }
    

    paintXY(graphics, x, y) {
        _myFontProcessor.process(graphics)
        super.paintXY(graphics, x, y)
        var xa = JR.i32(x + 2)
        graphics.drawString(_COST, xa, JR.i32(y + _adjustedCostLabelY), 0)
        graphics.drawString(_DOLLAR, xa, JR.i32(y + _adjustedCostY), 0)
        graphics.drawChars(_costString, 0, _costLength, JR.i32(x + _adjustedCostX), JR.i32(y + _adjustedCostY), 0)
        graphics.drawString(_LEVEL, xa, JR.i32(y + _adjustedLevelY), 0)
        graphics.drawChars(_levelString, 0, _levelLength, JR.i32(x + _adjustedLevelX), JR.i32(y + _adjustedLevelY), 0)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../../org/allbinary/logic/java/character/CharArrayFactory" for CharArrayFactory
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../org/allbinary/logic/math/PrimitiveLongUtil" for PrimitiveLongUtil
import "./RTSInterface" for RTSInterface

