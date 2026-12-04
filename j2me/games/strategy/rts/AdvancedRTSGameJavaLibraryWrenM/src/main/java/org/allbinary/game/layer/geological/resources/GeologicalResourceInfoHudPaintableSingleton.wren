/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR

class GeologicalResourceInfoHudPaintableSingleton is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GeologicalResourceInfoHudPaintable.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_GeologicalResourceInfoHudPaintableSingleton() {
  }

  construct new() {
    super()
    initFields_GeologicalResourceInfoHudPaintableSingleton()
  }
    

    static getInstance() {
        return GeologicalResourceInfoHudPaintableSingleton.instance
    }
}

import "./GeologicalResourceInfoHudPaintable" for GeologicalResourceInfoHudPaintable

