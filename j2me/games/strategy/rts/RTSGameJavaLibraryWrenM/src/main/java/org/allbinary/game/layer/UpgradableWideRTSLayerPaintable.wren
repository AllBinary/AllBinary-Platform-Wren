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
import "./RTSLayerCompositePaintable" for RTSLayerCompositePaintable

class UpgradableWideRTSLayerPaintable is RTSLayerCompositePaintable {
  cost { _cost }
  cost=(value) { _cost = value }

  initFields_UpgradableWideRTSLayerPaintable() {
    _cost = null
        _cost = StringUtil.getInstance().EMPTY_STRING
  }
    

    construct new(upgradableRTSLayerHudPaintable) {
        super(upgradableRTSLayerHudPaintable)
        initFields_UpgradableWideRTSLayerPaintable()
    }
    

    update(rtsLayer) {
        super.update(rtsLayer)
        this.setCost(StringMaker.new().append(this.getUpgradeCost()).append(CommonSeps.getInstance().SPACE).append(this.getDownGradeCost()).toString())
    }
    

    paint(graphics) {
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0)
    }
    

    setCost(cost) {
        _cost = cost
    }
    

    getCost() {
        return _cost
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./UpgradableRTSLayerHudPaintable" for UpgradableRTSLayerHudPaintable
import "./RTSLayer" for RTSLayer

