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
import "../../../../org/allbinary/graphics/paint/InitUpdatePaintable" for InitUpdatePaintable

class SelectionHudPaintable is InitUpdatePaintable {
  y { _y }
  y=(value) { _y = value }
  primitiveLongUtil { _primitiveLongUtil }
  primitiveLongUtil=(value) { _primitiveLongUtil = value }
  updateMyFontProcessor { _updateMyFontProcessor }
  updateMyFontProcessor=(value) { _updateMyFontProcessor = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  x { _x }
  x=(value) { _x = value }
  textX { _textX }
  textX=(value) { _textX = value }
  imageX { _imageX }
  imageX=(value) { _imageX = value }
  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  color { _color }
  color=(value) { _color = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  name { _name }
  name=(value) { _name = value }
  animationInterface { _animationInterface }
  animationInterface=(value) { _animationInterface = value }
  backgroundColor { _backgroundColor }
  backgroundColor=(value) { _backgroundColor = value }

  initFields_SelectionHudPaintable() {
    _y = 0
    _primitiveLongUtil = null
    _updateMyFontProcessor = null
    _myFontProcessor = null
    _x = 0
    _textX = 0
    _imageX = 0
    _basicColor = null
    _color = 0
    _width = 0
    _height = 0
    _name = null
    _animationInterface = null
    _backgroundColor = 0
        _y = (CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17)
        
        _updateMyFontProcessor = UpdateMyFontProcessor.new(this)
        _myFontProcessor = _updateMyFontProcessor
        _x = 0
        _textX = 0
        _imageX = 0
        _basicColor = BasicColorFactory.getInstance().BLACK
        _color = 0
        _width = 0
        _height = 0
        _name = StringUtil.getInstance().EMPTY_STRING
        _animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0)
        _backgroundColor = BasicColorFactory.getInstance().GREY.intValue()
  }
    

    construct new() {
    super()
    initFields_SelectionHudPaintable()
        this.update()
        _primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
    }
    

    updateMeasurement(graphics) {
        var commonButtons = CommonButtons.getInstance()
        var font = graphics.getFont()
        this.setHeight((commonButtons.STANDARD_BUTTON_SIZE + font.getHeight()))
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    update() {
        var commonButtons = CommonButtons.getInstance()
        var touchButtonLocationHelper = TouchButtonLocationHelper.new()
        var displayInfoSingleton = DisplayInfoSingleton.getInstance()
        _x = (commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf())
        _textX = JR.i32(this.getX() + 4)
        _width = (displayInfoSingleton.getLastWidth() - JR.i32(this.getX() * 2))
        _imageX = ((this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf()) - 10)
        _myFontProcessor = _updateMyFontProcessor
    }
    

    updateSelectionInfo() {
    }
    

    updateInfo() {
    }
    

    getPrimitiveLongUtil() {
        return _primitiveLongUtil
    }
    

    setAnimationInterface(animationInterface) {
        _animationInterface = animationInterface
    }
    

    getAnimationInterface() {
        return _animationInterface
    }
    

    setName(name) {
        _name = name
    }
    

    getName() {
        return _name
    }
    

    setBasicColorP(basicColor) {
        _basicColor = basicColor
        this.setColor(basicColor.intValue())
    }
    

    getBasicColorP() {
        return _basicColor
    }
    

    setColor(color) {
        _color = color
    }
    

    getColor() {
        return _color
    }
    

    getWidth() {
        return _width
    }
    

    setHeight(height) {
        _height = height
    }
    

    getHeight() {
        return _height
    }
    

    getX() {
        return _x
    }
    

    paint(graphics) {
        _myFontProcessor.process(graphics)
        graphics.setColor(_backgroundColor)
        graphics.drawRect(this.getX(), _y, this.getWidth(), this.getHeight())
        graphics.setColor(this.getColor())
        graphics.drawString(this.getName(), _textX, _y, 0)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/animation/Animation" for Animation
import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../org/allbinary/input/motion/button/CommonButtons" for CommonButtons
import "../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper" for TouchButtonLocationHelper
import "../../../../org/allbinary/logic/math/PrimitiveLongUtil" for PrimitiveLongUtil

