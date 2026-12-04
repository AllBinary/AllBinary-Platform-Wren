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

class LinePathAnimation is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = LinePathAnimation.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_LinePathAnimation() {
  }

  construct new() {
    super()
    initFields_LinePathAnimation()
  }
    

    static getInstance() {
        return LinePathAnimation.instance
    }
    

    paint(graphics, point, nextPoint, tiledLayer) {
        graphics.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY())
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/layer/Layer" for Layer

