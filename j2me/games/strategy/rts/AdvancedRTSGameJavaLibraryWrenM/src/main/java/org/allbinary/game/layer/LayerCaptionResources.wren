/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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

class LayerCaptionResources is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = LayerCaptionResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  RESOURCE { _RESOURCE }
  RESOURCE=(value) { _RESOURCE = value }

  initFields_LayerCaptionResources() {
    _RESOURCE = null
        _RESOURCE = "/unit_message_bubbled_box.png"
  }
    

    static getInstance() {
        return LayerCaptionResources.instance
    }
    

    construct new() {
    super()
    initFields_LayerCaptionResources()
    }
}


