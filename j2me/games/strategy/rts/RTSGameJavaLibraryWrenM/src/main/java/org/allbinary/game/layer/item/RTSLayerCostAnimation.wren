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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/animation/Animation" for Animation

class RTSLayerCostAnimation is Animation {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  primitiveLongUtil { _primitiveLongUtil }
  primitiveLongUtil=(value) { _primitiveLongUtil = value }
  DOLLAR { _DOLLAR }
  DOLLAR=(value) { _DOLLAR = value }
  image { _image }
  image=(value) { _image = value }
  layerInterfaceFactoryInterface { _layerInterfaceFactoryInterface }
  layerInterfaceFactoryInterface=(value) { _layerInterfaceFactoryInterface = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  costString { _costString }
  costString=(value) { _costString = value }
  len { _len }
  len=(value) { _len = value }
  adjustedCostX { _adjustedCostX }
  adjustedCostX=(value) { _adjustedCostX = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }

  initFields_RTSLayerCostAnimation() {
    _logUtil = null
    _primitiveLongUtil = null
    _DOLLAR = null
    _image = null
    _layerInterfaceFactoryInterface = null
    _myFontProcessor = null
    _costString = null
    _len = 0
    _adjustedCostX = 0
    _fontHeight = 0
        _logUtil = LogUtil.getInstance()
        _primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
        _DOLLAR = "$"
        
        
        _myFontProcessor = UpdateMyFontProcessor.new(this)
        _costString = NullUtil.getInstance().NULL_CHAR_ARRAY
        _len = 0
        _adjustedCostX = 0
        _fontHeight = 0
  }
    

    construct new(image, layerInterfaceFactoryInterface) {
    super()
    initFields_RTSLayerCostAnimation()
        _image = image
        _layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
        this.update()
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        _fontHeight = font.getHeight()
        _adjustedCostX = font.stringWidth(_DOLLAR)
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    onEvent(event) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onTechEvent(event) {
        var jerror0 = Fiber.new {
            this.update()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e)
        }
    }
    

    update() {
        _len = 0
        _costString = _primitiveLongUtil.getCharArray(_layerInterfaceFactoryInterface.getCost())
        _len = _primitiveLongUtil.getCurrentTotalDigits()
    }
    

    paintXY(graphics, x, y) {
        _myFontProcessor.process(graphics)
        super.paintXY(graphics, x, y)
        var adjustedCostY = (_image.getHeight() - _fontHeight)
        var xa = JR.i32(x + 2)
        graphics.drawString(_DOLLAR, xa, JR.i32(y + adjustedCostY), 0)
        graphics.drawChars(_costString, 0, _len, JR.i32(x + _adjustedCostX), JR.i32(y + adjustedCostY), 0)
    }
}

import "../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../org/allbinary/game/layer/CostLayerInterfaceFactoryInterface" for CostLayerInterfaceFactoryInterface
import "../../../../../org/allbinary/game/rts/technology/event/TechEventListenerInterface" for TechEventListenerInterface
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/math/PrimitiveLongUtil" for PrimitiveLongUtil
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings

