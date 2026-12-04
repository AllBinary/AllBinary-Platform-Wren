/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR

class ShapeTypeFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ShapeTypeFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  KEY_LINE { _KEY_LINE }
  KEY_LINE=(value) { _KEY_LINE = value }
  KEY_CIRCLE { _KEY_CIRCLE }
  KEY_CIRCLE=(value) { _KEY_CIRCLE = value }
  KEY_RECTANGLE { _KEY_RECTANGLE }
  KEY_RECTANGLE=(value) { _KEY_RECTANGLE = value }
  KEY_RECT { _KEY_RECT }
  KEY_RECT=(value) { _KEY_RECT = value }
  LINE { _LINE }
  LINE=(value) { _LINE = value }
  CIRCLE { _CIRCLE }
  CIRCLE=(value) { _CIRCLE = value }
  RECTANGLE { _RECTANGLE }
  RECTANGLE=(value) { _RECTANGLE = value }

  initFields_ShapeTypeFactory() {
    _KEY_LINE = null
    _KEY_CIRCLE = null
    _KEY_RECTANGLE = null
    _KEY_RECT = null
    _LINE = null
    _CIRCLE = null
    _RECTANGLE = null
        _KEY_LINE = "line"
        _KEY_CIRCLE = "circle"
        _KEY_RECTANGLE = "rectangle"
        _KEY_RECT = "rect"
        
        
        
  }
    

    static getInstance() {
        return ShapeTypeFactory.instance
    }
    

    construct new() {
    super()
    initFields_ShapeTypeFactory()
        _LINE = ShapeType.new(_KEY_LINE)
        _CIRCLE = ShapeType.new(_KEY_CIRCLE)
        _RECTANGLE = ShapeType.new(_KEY_RECTANGLE)
    }
}

import "./ShapeType" for ShapeType

