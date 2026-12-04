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
// package org.allbinary.graphics.opengles

import "../../../../allbinary_java" for JObject, JException, JR

class OpenGLFeatureUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLFeatureUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  anyThreed { _anyThreed }
  anyThreed=(value) { _anyThreed = value }

  initFields_OpenGLFeatureUtil() {
    _anyThreed = false
        
  }
    

    static getInstance() {
        return OpenGLFeatureUtil.instance
    }
    

    construct new() {
    super()
    initFields_OpenGLFeatureUtil()
        var openGLConfiguration = OpenGLConfiguration.getInstance()
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        _anyThreed = (openGLConfiguration.isOpenGL() && ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))))
    }
    

    isAnyThreed() {
        return _anyThreed
    }
}

import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "./OpenGLConfiguration" for OpenGLConfiguration
import "./OpenGLFeatureFactory" for OpenGLFeatureFactory

