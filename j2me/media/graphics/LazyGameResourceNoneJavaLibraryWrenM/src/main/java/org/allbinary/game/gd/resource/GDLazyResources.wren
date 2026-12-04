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
// package org.allbinary.game.gd.resource

import "../../../../../allbinary_java" for JObject, JException, JR

class GDLazyResources is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDLazyResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  imageResourceWidthArray { _imageResourceWidthArray }
  imageResourceWidthArray=(value) { _imageResourceWidthArray = value }
  imageResourceHeightArray { _imageResourceHeightArray }
  imageResourceHeightArray=(value) { _imageResourceHeightArray = value }
  requiredResourcesBeforeLoadingArray { _requiredResourcesBeforeLoadingArray }
  requiredResourcesBeforeLoadingArray=(value) { _requiredResourcesBeforeLoadingArray = value }

  initFields_GDLazyResources() {
    _imageResourceWidthArray = null
    _imageResourceHeightArray = null
    _requiredResourcesBeforeLoadingArray = null
        _imageResourceWidthArray = []
        _imageResourceHeightArray = []
        _requiredResourcesBeforeLoadingArray = []
  }

  construct new() {
    super()
    initFields_GDLazyResources()
  }
    

    static getInstance() {
        return GDLazyResources.instance
    }
}


