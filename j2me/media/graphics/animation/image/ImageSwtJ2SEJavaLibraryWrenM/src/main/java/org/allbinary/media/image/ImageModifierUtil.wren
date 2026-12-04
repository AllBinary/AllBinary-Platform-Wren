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

class ImageModifierUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageModifierUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  imageCopyUtil { _imageCopyUtil }
  imageCopyUtil=(value) { _imageCopyUtil = value }
  features { _features }
  features=(value) { _features = value }

  initFields_ImageModifierUtil() {
    _logUtil = null
    _imageCopyUtil = null
    _features = null
        _logUtil = LogUtil.getInstance()
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _features = Features.getInstance()
  }

  construct new() {
    super()
    initFields_ImageModifierUtil()
  }
    

    static getInstanceOrCreate() {
        return ImageModifierUtil.instance
    }
    

    setBasicColorP(basicColor) {
    }
    

    setColor(unusedOriginalImage, image, imageIndex, basicColor) {
        var newBufferedImage = null
        if (image.isMutable()) {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        } else {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        }
        var r = basicColor.red
        var g = basicColor.green
        var b = basicColor.blue
        var width = image.getWidth()
        var height = image.getHeight()
        var imageData = newBufferedImage.getImageData()
        if ((imageData.depth == 24)) {
            var rx = 0
            var gx = 0
            var bx = 0
            var index3 = 0
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < width))) break
                if (true) {
                    var index2 = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 + 1)
                        }
                        jfirst = false
                        if (!((index2 < height))) break
                    index3 = (((index2 * imageData.bytesPerLine)) + (JR.i32(index * 4)))
                    rx = JR.shl(((imageData.data[index3] & 0xFF)), 16)
                    gx = JR.shl(((imageData.data[JR.i32(index3 + 1)] & 0xFF)), 8)
                    bx = ((imageData.data[JR.i32(index3 + 2)] & 0xFF))
                    if ((((rx != 0) || (gx != 0)) || (bx != 0))) {
                        imageData.data[index3] = JR.i8(r)
                        imageData.data[JR.i32(index3 + 1)] = JR.i8(g)
                        imageData.data[JR.i32(index3 + 2)] = JR.i8(b)
                    }
                    }
                }
                }
            }
        }
    }
    

    changeColor(unusedOriginalImage, image, imageIndex, basicColor) {
        if (_features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if ((image.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent()
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent()
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent()
                return
            }
        }
        var newBufferedImage = null
        if (image.isMutable()) {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        } else {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        }
        var MAX = 255
        var r = ((basicColor.red) / MAX)
        var g = ((basicColor.green) / MAX)
        var b = ((basicColor.blue) / MAX)
        var rx = 0
        var gx = 0
        var bx = 0
        var imageData = newBufferedImage.getImageData()
        if ((imageData.depth == 24)) {
            var size = imageData.data.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 4)
                    }
                    jfirst = false
                    if (!((index < size))) break
                rx = JR.shl(((imageData.data[index] & 0xFF)), 16)
                gx = JR.shl(((imageData.data[JR.i32(index + 1)] & 0xFF)), 8)
                bx = ((imageData.data[JR.i32(index + 2)] & 0xFF))
                rx = JR.i32(JR.d2i((rx * r)))
                gx = JR.i32(JR.d2i((gx * g)))
                bx = JR.i32(JR.d2i((bx * b)))
                imageData.data[index] = JR.i8(rx)
                imageData.data[JR.i32(index + 1)] = JR.i8(gx)
                imageData.data[JR.i32(index + 2)] = JR.i8(bx)
                }
            }
        }
    }
    

    setAlpha(unusedOriginalImage, image, imageIndex, alphaInt) {
        if (_features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if ((image.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
                openGLESImage.openGLESImageProperties.alphaf = ((alphaInt) / 255)
                return
            }
        }
        this.setAlphaSWT(image, alphaInt)
    }
    

    setAlphaSWT(image, alphaInt) {
        var alpha = JR.i8(alphaInt)
        var newBufferedImage = null
        if (image.isMutable()) {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        } else {
            var swtImage = image
            newBufferedImage = swtImage.getImage()
        }
        newBufferedImage.getImageData().alpha = alpha
    }
    

    getImageArray(originalImageArray) {
        var jerror0 = Fiber.new {
            var newImageArray = List.filled(originalImageArray.count, null)
            var size = newImageArray.count
            var originalImage = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                originalImage = originalImageArray[index]
                var image = _imageCopyUtil.createImage(originalImage)
                newImageArray[index] = image
                }
            }
            return newImageArray
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "getImageArray", e)
            return originalImageArray
        }
    }
    

    handleImage(imageArray, index, image) {
    }
    

    reset() {
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/image/opengles/ModifierOpenGLESImageProcessor" for ModifierOpenGLESImageProcessor
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/eclipse/swt/graphics/ImageData" for ImageData
import "../../../../org/microemu/device/swt/SwtImmutableImage" for SwtImmutableImage
import "../../../../org/microemu/device/swt/SwtMutableImage" for SwtMutableImage
import "./ImageCopyUtil" for ImageCopyUtil
import "./SwtOpenGLESImageBridge" for SwtOpenGLESImageBridge

