/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR

class ColorFromEventUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ColorFromEventUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  YELLOW { _YELLOW }
  YELLOW=(value) { _YELLOW = value }
  COLOR_INT { _COLOR_INT }
  COLOR_INT=(value) { _COLOR_INT = value }

  initFields_ColorFromEventUtil() {
    _YELLOW = null
    _COLOR_INT = 0
        _YELLOW = BasicColorFactory.getInstance().YELLOW
        _COLOR_INT = _YELLOW.intValue()
  }

  construct new() {
    super()
    initFields_ColorFromEventUtil()
  }
    

    static getInstance() {
        return ColorFromEventUtil.instance
    }
    

    getForegroundColor(gameCanvasInterface) {
        var color = _YELLOW
        var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager()
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        if ((geographicMapInterface != null)) {
            var foregroundBasicColor = geographicMapInterface.getForegroundBasicColor()
            color = foregroundBasicColor
        }
        return color
    }
}

import "../../../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "./GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "./BasicGeographicMap" for BasicGeographicMap

