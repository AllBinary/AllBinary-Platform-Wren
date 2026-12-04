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
import "../../../../org/allbinary/graphics/paint/Paintable" for Paintable

class RTSLayerCompositePaintable is Paintable {
  upgradeCost { _upgradeCost }
  upgradeCost=(value) { _upgradeCost = value }
  downGradeCost { _downGradeCost }
  downGradeCost=(value) { _downGradeCost = value }
  UPGRADE { _UPGRADE }
  UPGRADE=(value) { _UPGRADE = value }
  DOWNGRADE { _DOWNGRADE }
  DOWNGRADE=(value) { _DOWNGRADE = value }
  upgradableRTSLayerHudPaintable { _upgradableRTSLayerHudPaintable }
  upgradableRTSLayerHudPaintable=(value) { _upgradableRTSLayerHudPaintable = value }

  initFields_RTSLayerCompositePaintable() {
    _upgradeCost = null
    _downGradeCost = null
    _UPGRADE = null
    _DOWNGRADE = null
    _upgradableRTSLayerHudPaintable = null
        _upgradeCost = StringUtil.getInstance().EMPTY_STRING
        _downGradeCost = StringUtil.getInstance().EMPTY_STRING
        _UPGRADE = "Up: $"
        _DOWNGRADE = "Down: $-"
        
  }
    

    construct new(upgradableRTSLayerHudPaintable) {
    super()
    initFields_RTSLayerCompositePaintable()
        _upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable
    }
    

    update(rtsLayer) {
        if (rtsLayer.isUpgradeable()) {
            this.setUpgradeCost(StringMaker.new().append(_UPGRADE).appendint(JR.i32(rtsLayer.getUpgradeCost())).toString())
        } else {
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING)
        }
        if (rtsLayer.isDowngradeable()) {
            this.setDownGradeCost(StringMaker.new().append(_DOWNGRADE).appendint(JR.i32(rtsLayer.getDowngradeCost())).toString())
        } else {
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING)
        }
    }
    

    paint(graphics) {
        graphics.drawString(this.getDownGradeCost(), _upgradableRTSLayerHudPaintable.textX, _upgradableRTSLayerHudPaintable.costY1, 0)
        graphics.drawString(this.getUpgradeCost(), _upgradableRTSLayerHudPaintable.textX, _upgradableRTSLayerHudPaintable.costY, 0)
    }
    

    setUpgradeCost(upgradeCost) {
        _upgradeCost = upgradeCost
    }
    

    getUpgradeCost() {
        return _upgradeCost
    }
    

    setDownGradeCost(downGradeCost) {
        _downGradeCost = downGradeCost
    }
    

    getDownGradeCost() {
        return _downGradeCost
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./UpgradableRTSLayerHudPaintable" for UpgradableRTSLayerHudPaintable
import "./RTSLayer" for RTSLayer

