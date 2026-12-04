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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/graphics/paint/InitUpdatePaintable" for InitUpdatePaintable

class RTSLayerInfoPaintable is InitUpdatePaintable {
  initUpdatePaintable { _initUpdatePaintable }
  initUpdatePaintable=(value) { _initUpdatePaintable = value }

  initFields_RTSLayerInfoPaintable() {
    _initUpdatePaintable = null
        _initUpdatePaintable = NullInitUpdatePaintable.getInstance()
  }
    

    construct new() {
    super()
    initFields_RTSLayerInfoPaintable()
    }
    

    update() {
        _initUpdatePaintable.update()
    }
    

    paint(graphics) {
        _initUpdatePaintable.paint(graphics)
    }
    

    updateRTSLayerInfoInit(hudPaintable) {
        _initUpdatePaintable = hudPaintable
    }
    

    updateRTSLayerInfoSelection(hudPaintable) {
        hudPaintable.updateSelectionInfo()
        _initUpdatePaintable = hudPaintable
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" for NullInitUpdatePaintable
import "./SelectionHudPaintable" for SelectionHudPaintable

