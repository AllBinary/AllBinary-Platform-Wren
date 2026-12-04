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
// package org.allbinary.media.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class ImageRotationUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageRotationUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  imageSwtRotationUtil { _imageSwtRotationUtil }
  imageSwtRotationUtil=(value) { _imageSwtRotationUtil = value }
  features { _features }
  features=(value) { _features = value }

  initFields_ImageRotationUtil() {
    _imageSwtRotationUtil = null
    _features = null
        _imageSwtRotationUtil = ImageSwtRotationUtil.getInstance()
        _features = Features.getInstance()
  }
    

    static getInstance() {
        return ImageRotationUtil.instance
    }
    

    construct new() {
    super()
    initFields_ImageRotationUtil()
    }
    

    rotateImage(originalImage, image, totalAngle) {
        var originalImage2 = originalImage
        if (_features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if ((image.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.openGLESImageProperties.angle = totalAngle
                return
            } else {
                PreLogUtil.put("OpenGL but image is: " + JR.str(image) + " type: " + JR.str(image.getType()), this, "rotateImage")
            }
        }
        var originalSwtImage = (originalImage2.getImage())
        var gc = null
        var copySwtImage = null
        if (image.isMutable()) {
            var swtImage = image
            copySwtImage = swtImage.getImage()
            gc = swtImage.getGc()
            _imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle)
        } else {
            PreLogUtil.put("No rotation for: " + image.toString(), this, "rotateImage")
        }
    }
    

    createRotatedImage(originalImage, rotationInDegrees) {
        return originalImage
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/eclipse/swt/graphics/GC" for GC
import "../../../../org/microemu/device/swt/SwtMutableImage" for SwtMutableImage
import "./ImageSwtRotationUtil" for ImageSwtRotationUtil
import "./SwtOpenGLESImageBridge" for SwtOpenGLESImageBridge

