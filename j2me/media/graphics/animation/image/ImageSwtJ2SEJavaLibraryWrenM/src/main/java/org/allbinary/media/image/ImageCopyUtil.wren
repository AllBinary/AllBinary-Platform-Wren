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

class ImageCopyUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageCopyUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  gameFeatureFactory { _gameFeatureFactory }
  gameFeatureFactory=(value) { _gameFeatureFactory = value }
  features { _features }
  features=(value) { _features = value }
  openGLFeatureFactory { _openGLFeatureFactory }
  openGLFeatureFactory=(value) { _openGLFeatureFactory = value }
  openGLUtil { _openGLUtil }
  openGLUtil=(value) { _openGLUtil = value }
  openGLESImageExclusionUtil { _openGLESImageExclusionUtil }
  openGLESImageExclusionUtil=(value) { _openGLESImageExclusionUtil = value }
  NO_COPY { _NO_COPY }
  NO_COPY=(value) { _NO_COPY = value }
  UNABLE { _UNABLE }
  UNABLE=(value) { _UNABLE = value }
  INFORMATION { _INFORMATION }
  INFORMATION=(value) { _INFORMATION = value }
  LEADERBOARD { _LEADERBOARD }
  LEADERBOARD=(value) { _LEADERBOARD = value }

  initFields_ImageCopyUtil() {
    _logUtil = null
    _commonStrings = null
    _gameFeatureFactory = null
    _features = null
    _openGLFeatureFactory = null
    _openGLUtil = null
    _openGLESImageExclusionUtil = null
    _NO_COPY = null
    _UNABLE = null
    _INFORMATION = null
    _LEADERBOARD = null
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _gameFeatureFactory = GameFeatureFactory.getInstance()
        _features = Features.getInstance()
        _openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        _openGLUtil = OpenGLUtil.getInstance()
        _openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
        _NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
        _UNABLE = "Unable to scale image without dimensions"
        _INFORMATION = "about_"
        _LEADERBOARD = "leaderboard"
  }
    

    static getInstance() {
        return ImageCopyUtil.instance
    }
    

    construct new() {
    super()
    initFields_ImageCopyUtil()
    }
    

    createImageForRotation(originalImage) {
        if (_features.isFeature(_openGLFeatureFactory.OPENGL)) {
            var image = originalImage
            image = SwtOpenGLESImageBridge.addImage(_openGLUtil, image)
            return image
        } else {
            return this.createImage(originalImage)
        }
    }
    

    createImage(originalImage) {
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return originalImage
        }
        var originalImage2 = originalImage
        if (_features.isFeature(_openGLFeatureFactory.OPENGL)) {
            if ((originalImage.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
            }
        }
        var image = null
        if (originalImage2.isMutable()) {
            var originalMutableImage = originalImage2
            image = SwtMutableImage.new(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()))
        } else {
            var originalImmutableImage = originalImage2
            image = SwtMutableImage.new(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()))
        }
        image = SwtOpenGLESImageBridge.addImage(_openGLUtil, image)
        return image
    }
    

    createImageWH(originalImage, width, height, mutable) {
        var originalImage2 = originalImage
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return originalImage
        }
        if (_features.isFeature(_openGLFeatureFactory.OPENGL)) {
            if (SwtOpenGLESImageBridge.isCustomScaling(_openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable)
            }
            if ((originalImage.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
            }
        }
        var image = null
        if ((originalImage2.isMutable() && mutable)) {
            var originalMutableImage = originalImage2
            if ((originalMutableImage.getImage() != null)) {
                var imageData2 = originalMutableImage.image.getImageData()
                var imageData = imageData2.scaledTo(width, height)
                image = SwtMutableImage.new(SwtDeviceComponent.createImage(imageData))
            } else {
                image = SwtMutableImage.new(originalMutableImage.getName(), PostLoadSwtMutableImageProcessor.new(originalMutableImage))
            }
        } else {
            var originalImmutableImage = originalImage2
            if ((originalImmutableImage.getImage() != null)) {
                var imageData2 = originalImmutableImage.image.getImageData()
                if (((width > 0) && (height > 0))) {
                    var imageData = imageData2.scaledTo(width, height)
                    image = SwtImmutableImage.new(originalImage.getName(), SwtDeviceComponent.createImage(imageData))
                } else {
                    _logUtil.putF(_UNABLE, this, _commonStrings.CONSTRUCTOR)
                    image = SwtImmutableImage.new(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
                }
            } else {
                image = SwtImmutableImage.new(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
            }
        }
        image = SwtOpenGLESImageBridge.addImage(_openGLUtil, image)
        return image
    }
    

    createImage2(originalImage, width, height, mutable) {
        var originalImage2 = originalImage
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return originalImage
        }
        var image = null
        if (_features.isFeature(_openGLFeatureFactory.OPENGL)) {
            var displayInfoSingleton = DisplayInfoSingleton.getInstance()
            if ((originalImage.getType() >= OpenGLESImage.TYPE)) {
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                var openGLESImageProperties = openGLESImage.openGLESImageProperties
                var openGLWidth = openGLESImage.openGLBitmap.getWidth()
                var openGLHeight = openGLESImage.openGLBitmap.getHeight()
                openGLESImageProperties.scaleX2 = (((width) / openGLWidth))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = (((height) / openGLHeight))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                openGLESImageProperties.scaleX = (openGLESImageProperties.scaleX * 0.75)
                openGLESImageProperties.scaleY = (openGLESImageProperties.scaleY * 0.75)
                if (((originalImage.getHeight() % 2) != 0)) {
                    openGLESImageProperties.scaleX2 = (openGLESImageProperties.scaleX2 + (1.0 / openGLWidth))
                    openGLESImageProperties.scaleY2 = (openGLESImageProperties.scaleY2 + (1.0 / openGLHeight))
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage)
            } else {
                image = originalImage
                var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(_openGLUtil, image))
                var openGLESImageProperties = openGLESImage.openGLESImageProperties
                openGLESImageProperties.scaleX2 = (((width) / openGLESImage.getWidth()))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = (((height) / openGLESImage.getHeight()))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                if (image.getName().startsWith(_INFORMATION)) {
                    openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
                    var openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
                    openGLESDeviceImageTranslate.translateX = ((displayInfoSingleton.getLastWidth() / 1.4) / openGLESImageProperties.scaleX)
                    openGLESDeviceImageTranslate.translateY = ((displayInfoSingleton.getLastHeight() / 4) / openGLESImageProperties.scaleY)
                    openGLESImageProperties.scaleX = (openGLESImageProperties.scaleX * 0.25)
                    openGLESImageProperties.scaleY = (openGLESImageProperties.scaleY * 0.25)
                } else {
                    openGLESImageProperties.scaleX = (openGLESImageProperties.scaleX * 0.75)
                    openGLESImageProperties.scaleY = (openGLESImageProperties.scaleY * 0.75)
                    if (image.getName().startsWith(_LEADERBOARD)) {
                        openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
                        var openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
                        openGLESDeviceImageTranslate.translateX = ((-displayInfoSingleton.getLastWidth() / 40) / openGLESImageProperties.scaleX)
                    }
                    if (image.getName().startsWith(_LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0
                        openGLESImageProperties.scaleY = 1.0
                    }
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage)
            }
        } else {
            if ((originalImage2.isMutable() && mutable)) {
                var originalMutableImage = originalImage2
                if ((originalMutableImage.getImage() != null)) {
                    var imageData2 = originalMutableImage.image.getImageData()
                    var imageData = imageData2.scaledTo(width, height)
                    image = SwtMutableImage.new(SwtDeviceComponent.createImage(imageData))
                } else {
                    image = SwtMutableImage.new(originalMutableImage.getName(), PostLoadSwtMutableImageProcessor.new(originalMutableImage))
                }
            } else {
                var originalImmutableImage = originalImage2
                if ((originalImmutableImage.getImage() != null)) {
                    var imageData2 = originalImmutableImage.image.getImageData()
                    var imageData = imageData2.scaledTo(width, height)
                    image = SwtImmutableImage.new(originalImage.getName(), SwtDeviceComponent.createImage(imageData))
                } else {
                    image = SwtImmutableImage.new(originalImmutableImage.getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
                }
            }
            image = SwtOpenGLESImageBridge.addImage(_openGLUtil, image)
        }
        return image
    }
    

    createImageScale(originalImage, canvasScale, resize) {
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return originalImage
        }
        var newWidth = JR.i32(((originalImage.getWidth() * canvasScale)))
        var newHeight = JR.i32(((originalImage.getHeight() * canvasScale)))
        if (resize) {
            if ((newWidth < newHeight)) {
                newWidth = newHeight
            }
            if ((newHeight < newWidth)) {
                newHeight = newWidth
            }
        }
        var image = this.createImageWH(originalImage, newWidth, newHeight, true)
        if (image.isMutable()) {
            var originalImageData = (originalImage.getImage()).getImageData()
            var mutableImage2 = image
            var halfWidthDelta = (((newWidth - originalImage.getWidth())) / 2)
            var halfHeightDelta = (((newHeight - originalImage.getHeight())) / 2)
            var originalPixelArray = List.filled((originalImage.getWidth() * originalImage.getHeight()), 0)
            var newPixelArray = List.filled((image.getWidth() * image.getHeight()), 0)
            var width = originalImage.getWidth()
            var height = originalImage.getHeight()
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < height))) break
                originalImageData.getPixels(0, i, width, originalPixelArray, (JR.i32(i * width)))
                }
            }
            if (true) {
                var index = halfWidthDelta
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < width))) break
                if (true) {
                    var index2 = halfHeightDelta
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 + 1)
                        }
                        jfirst = false
                        if (!((index2 < height))) break
                    newPixelArray[JR.i32(index + (JR.i32(index2 * width)))] = originalPixelArray[JR.i32((JR.i32(index - halfWidthDelta)) + (JR.i32((JR.i32(index2 - halfHeightDelta)) * width)))]
                    }
                }
                }
            }
            (mutableImage2.getImage()).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0)
            return image
        } else {
            var originalImmutableImage = image
            var originalImageData = (originalImage.getImage()).getImageData()
            var halfWidthDelta = (((newWidth - originalImage.getWidth())) / 2)
            var halfHeightDelta = (((newHeight - originalImage.getHeight())) / 2)
            var originalPixelArray = List.filled((originalImage.getWidth() * originalImage.getHeight()), 0)
            var newPixelArray = List.filled((image.getWidth() * image.getHeight()), 0)
            var width = originalImage.getWidth()
            var height = originalImage.getHeight()
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < height))) break
                originalImageData.getPixels(0, i, width, originalPixelArray, (JR.i32(i * width)))
                }
            }
            if (true) {
                var index = halfWidthDelta
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < width))) break
                if (true) {
                    var index2 = halfHeightDelta
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 + 1)
                        }
                        jfirst = false
                        if (!((index2 < height))) break
                    newPixelArray[JR.i32(index + (JR.i32(index2 * width)))] = originalPixelArray[JR.i32((JR.i32(index - halfWidthDelta)) + (JR.i32((JR.i32(index2 - halfHeightDelta)) * width)))]
                    }
                }
                }
            }
            (originalImmutableImage.getImage()).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0)
            return image
        }
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLUtil" for OpenGLUtil
import "../../../../org/allbinary/image/opengles/OpenGLESDeviceImageTranslate" for OpenGLESDeviceImageTranslate
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil" for OpenGLESImageExclusionUtil
import "../../../../org/allbinary/image/opengles/OpenGLESImageProperties" for OpenGLESImageProperties
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/eclipse/swt/graphics/ImageData" for ImageData
import "../../../../org/microemu/app/ui/swt/SwtDeviceComponent" for SwtDeviceComponent
import "../../../../org/microemu/device/swt/PostLoadSwtImmutableImageProcessor" for PostLoadSwtImmutableImageProcessor
import "../../../../org/microemu/device/swt/PostLoadSwtMutableImageProcessor" for PostLoadSwtMutableImageProcessor
import "../../../../org/microemu/device/swt/SwtImmutableImage" for SwtImmutableImage
import "../../../../org/microemu/device/swt/SwtMutableImage" for SwtMutableImage
import "./SwtOpenGLESImageBridge" for SwtOpenGLESImageBridge

