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
// package org.allbinary.media.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class ImageJ2MEScaleUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageJ2MEScaleUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_ImageJ2MEScaleUtil() {
  }
    

    static getInstance() {
        return ImageJ2MEScaleUtil.instance
    }
    

    construct new() {
    super()
    initFields_ImageJ2MEScaleUtil()
    }
    

    scaleArray(images, width, height) {
        var scaledImages = List.filled(images.count, null)
        if (true) {
            var index = images.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            scaledImages[index] = this.scale(images[index], width, height)
            }
        }
        return scaledImages
    }
    

    scale(image, width, height) {
        var scaledImage = ImageCopyUtil.getInstance().createImageWH(image, width, height, true)
        return scaledImage
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "./ImageCopyUtil" for ImageCopyUtil

