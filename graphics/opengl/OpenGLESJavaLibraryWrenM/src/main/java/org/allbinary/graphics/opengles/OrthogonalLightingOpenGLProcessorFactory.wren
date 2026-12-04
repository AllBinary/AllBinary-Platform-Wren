/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles

import "../../../../allbinary_java" for JObject, JException, JR

class OrthogonalLightingOpenGLProcessorFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OrthogonalLightingOpenGLProcessorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  sceneLightingOrthogonalModeOpenGLProcessor { _sceneLightingOrthogonalModeOpenGLProcessor }
  sceneLightingOrthogonalModeOpenGLProcessor=(value) { _sceneLightingOrthogonalModeOpenGLProcessor = value }
  sceneLightsOrthogonalModeOpenGLProcessor { _sceneLightsOrthogonalModeOpenGLProcessor }
  sceneLightsOrthogonalModeOpenGLProcessor=(value) { _sceneLightsOrthogonalModeOpenGLProcessor = value }

  initFields_OrthogonalLightingOpenGLProcessorFactory() {
    _sceneLightingOrthogonalModeOpenGLProcessor = null
    _sceneLightsOrthogonalModeOpenGLProcessor = null
        _sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
        _sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  }

  construct new() {
    super()
    initFields_OrthogonalLightingOpenGLProcessorFactory()
  }
    

    static getInstance() {
        return OrthogonalLightingOpenGLProcessorFactory.instance
    }
}

import "./NullOpenGLProcessorFactory" for NullOpenGLProcessorFactory
import "./OpenGLProcessor" for OpenGLProcessor

