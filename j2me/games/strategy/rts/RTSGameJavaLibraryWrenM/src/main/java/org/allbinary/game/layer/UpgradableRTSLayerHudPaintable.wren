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

class UpgradableRTSLayerHudPaintable is SelectionHudPaintable {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = UpgradableRTSLayerHudPaintable.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  PERCENT { _PERCENT }
  PERCENT=(value) { _PERCENT = value }
  rtsLayer { _rtsLayer }
  rtsLayer=(value) { _rtsLayer = value }
  costY { _costY }
  costY=(value) { _costY = value }
  costY1 { _costY1 }
  costY1=(value) { _costY1 = value }
  percentCompleteX2 { _percentCompleteX2 }
  percentCompleteX2=(value) { _percentCompleteX2 = value }
  rtsLayerCompositePaintableLateInit { _rtsLayerCompositePaintableLateInit }
  rtsLayerCompositePaintableLateInit=(value) { _rtsLayerCompositePaintableLateInit = value }
  charHeight { _charHeight }
  charHeight=(value) { _charHeight = value }
  charWidth { _charWidth }
  charWidth=(value) { _charWidth = value }
  percentComplete { _percentComplete }
  percentComplete=(value) { _percentComplete = value }
  percentCompleteX { _percentCompleteX }
  percentCompleteX=(value) { _percentCompleteX = value }
  percentCompleteArray { _percentCompleteArray }
  percentCompleteArray=(value) { _percentCompleteArray = value }
  currentTotalDigits { _currentTotalDigits }
  currentTotalDigits=(value) { _currentTotalDigits = value }

  initFields_UpgradableRTSLayerHudPaintable() {
    _PERCENT = null
    _rtsLayer = null
    _costY = 0
    _costY1 = 0
    _percentCompleteX2 = 0
    _rtsLayerCompositePaintableLateInit = null
    _charHeight = 0
    _charWidth = 0
    _percentComplete = 0
    _percentCompleteX = 0
    _percentCompleteArray = null
    _currentTotalDigits = 0
        _PERCENT = "\%"
        _rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
        _costY = 0
        _costY1 = 0
        _percentCompleteX2 = 0
        _rtsLayerCompositePaintableLateInit = null
        _charHeight = 0
        _charWidth = 0
        _percentComplete = 0
        _percentCompleteX = 0
        _percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray()
        _currentTotalDigits = 0
  }
    

    static getInstance() {
        return UpgradableRTSLayerHudPaintable.instance
    }
    

    construct new() {
    super()
    initFields_UpgradableRTSLayerHudPaintable()
    }
    

    updateMeasurement(graphics) {
        super.updateMeasurement(graphics)
        var font = graphics.getFont()
        _charHeight = font.getHeight()
        _charWidth = MyFontProcessor.defaultCharWidth(font)
    }
    

    update() {
        super.update()
        var commonButtons = CommonButtons.getInstance()
        _costY = ((this.y + commonButtons.STANDARD_BUTTON_SIZE))
        _costY1 = (((this.y + commonButtons.STANDARD_BUTTON_SIZE) - _charHeight))
        _percentCompleteX2 = ((this.imageX + commonButtons.STANDARD_BUTTON_SIZE) - _charWidth)
        var displayInfoSingleton = DisplayInfoSingleton.getInstance()
        if ((displayInfoSingleton.getLastWidth() > 320)) {
            _rtsLayerCompositePaintableLateInit = UpgradableWideRTSLayerPaintable.new(this)
        } else {
            _rtsLayerCompositePaintableLateInit = RTSLayerCompositePaintable.new(this)
        }
    }
    

    updateSelectionInfo() {
        var rtsLayer = this.getRtsLayer()
        _rtsLayerCompositePaintableLateInit.update(rtsLayer)
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface())
        this.setName(rtsLayer.getName())
    }
    

    updateInfo() {
        var rtsLayer = this.getRtsLayer()
        _percentComplete = rtsLayer.getPercentComplete()
        if ((_percentComplete < 10)) {
            _percentCompleteX = 32
        } else if ((_percentComplete < 100)) {
            _percentCompleteX = 24
        } else {
            _percentCompleteX = 16
        }
        _percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(_percentComplete)
        _currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits()
    }
    

    paint(graphics) {
        super.paint(graphics)
        _rtsLayerCompositePaintableLateInit.paint(graphics)
        graphics.drawChars(_percentCompleteArray, 0, _currentTotalDigits, (this.imageX + _percentCompleteX), _costY, 0)
        graphics.drawString(_PERCENT, _percentCompleteX2, _costY, 0)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)
    }
    

    setRtsLayer(rtsLayer) {
        _rtsLayer = rtsLayer
    }
    

    getRtsLayer() {
        return _rtsLayer
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/logic/java/character/CharArrayFactory" for CharArrayFactory
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../org/allbinary/input/motion/button/CommonButtons" for CommonButtons
import "./RTSLayerCompositePaintable" for RTSLayerCompositePaintable
import "./UpgradableWideRTSLayerPaintable" for UpgradableWideRTSLayerPaintable
import "./RTSLayer" for RTSLayer

