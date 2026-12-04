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

class RTSLayerHudPaintable is SelectionHudPaintable {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSLayerHudPaintable.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  weaponProperties { _weaponProperties }
  weaponProperties=(value) { _weaponProperties = value }
  rtsLayer { _rtsLayer }
  rtsLayer=(value) { _rtsLayer = value }
  costY { _costY }
  costY=(value) { _costY = value }
  costY1 { _costY1 }
  costY1=(value) { _costY1 = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }

  initFields_RTSLayerHudPaintable() {
    _weaponProperties = null
    _rtsLayer = null
    _costY = 0
    _costY1 = 0
    _fontHeight = 0
        _weaponProperties = StringUtil.getInstance().getArrayInstance()
        _rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
        _costY = 0
        _costY1 = 0
        _fontHeight = 0
  }
    

    static getInstance() {
        return RTSLayerHudPaintable.instance
    }
    

    construct new() {
    super()
    initFields_RTSLayerHudPaintable()
    }
    

    updateMeasurement(graphics) {
        super.updateMeasurement(graphics)
        var font = graphics.getFont()
        _fontHeight = font.getHeight()
        _costY1 = ((this.y + (JR.i32((JR.i32(_weaponProperties.count + 1)) * _fontHeight))))
        if (!AndroidUtil.isAndroid()) {
            _costY = _costY1
        } else {
            _costY = ((this.y + (JR.i32((JR.i32(_weaponProperties.count + 2)) * _fontHeight))))
        }
    }
    

    updateSelectionInfo() {
        this.setName(this.getRtsLayer().getName())
        var partInterface = this.getRtsLayer().getPartInterfaceArray()[0]
        _weaponProperties = partInterface.getWeaponProperties().toStringArray()
        this.myFontProcessor = this.updateMyFontProcessor
    }
    

    paint(graphics) {
        super.paint(graphics)
        var size = _weaponProperties.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            graphics.drawString(_weaponProperties[index], this.textX, (this.y + (JR.i32((JR.i32(index + 1)) * _fontHeight))), 0)
            }
        }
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
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/AndroidUtil" for AndroidUtil
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/game/part/weapon/BasicWeaponPart" for BasicWeaponPart
import "../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "./RTSLayer" for RTSLayer

