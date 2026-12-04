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
// package org.allbinary

import "../../allbinary_java" for JObject, JException, JR

class DisposalUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = DisposalUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }

  initFields_DisposalUtil() {
    _commonStrings = null
        _commonStrings = CommonStrings.getInstance()
  }

  construct new() {
    super()
    initFields_DisposalUtil()
  }
    

    static getInstance() {
        return DisposalUtil.instance
    }
    

    disposeImage(image) {
        if ((image == null)) {
            return
        }
        if (image.isMutable()) {
            var mutableImage = image
            this.disposeResource(mutableImage.getImage())
        } else {
        }
    }
    

    disposeResource(resource) {
        if (!resource.isDisposed()) {
            System.print(JR.str(_commonStrings.CLOSE))
            resource.dispose()
        }
    }
}

import "../../javax/microedition/lcdui/Image" for Image
import "../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../org/eclipse/swt/graphics/Resource" for Resource
import "../../org/microemu/device/swt/SwtMutableImage" for SwtMutableImage
import "../../java/lang/System" for JSystem

