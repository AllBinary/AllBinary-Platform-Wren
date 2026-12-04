/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "./LinePathAnimation" for LinePathAnimation

class LinePathRelativeAnimation is LinePathAnimation {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = LinePathRelativeAnimation.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }

  initFields_LinePathRelativeAnimation() {
  }

  construct new() {
    super()
    initFields_LinePathRelativeAnimation()
  }
    

    static getInstance() {
        return LinePathRelativeAnimation.instanceC
    }
    

    paint(graphics, point, nextPoint, tiledLayer) {
        graphics.drawLine((nextPoint.getX() - tiledLayer.getXP()), (nextPoint.getY() - tiledLayer.getYP()), (point.getX() - tiledLayer.getXP()), (point.getY() - tiledLayer.getYP()))
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/layer/Layer" for Layer

