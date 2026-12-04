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

class ImageScaleUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageScaleUtil.new()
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
  imageCopyUtil { _imageCopyUtil }
  imageCopyUtil=(value) { _imageCopyUtil = value }
  gameFeatureFactory { _gameFeatureFactory }
  gameFeatureFactory=(value) { _gameFeatureFactory = value }
  features { _features }
  features=(value) { _features = value }
  NO_COPY { _NO_COPY }
  NO_COPY=(value) { _NO_COPY = value }

  initFields_ImageScaleUtil() {
    _logUtil = null
    _commonStrings = null
    _imageCopyUtil = null
    _gameFeatureFactory = null
    _features = null
    _NO_COPY = null
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _gameFeatureFactory = GameFeatureFactory.getInstance()
        _features = Features.getInstance()
        _NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
  }
    

    static getInstance() {
        return ImageScaleUtil.instance
    }
    

    construct new() {
    super()
    initFields_ImageScaleUtil()
    }
    

    createImage2(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached) {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)
    }
    

    createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) {
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return originalImage
        }
        var width = originalImage.getWidth()
        var height = originalImage.getHeight()
        var scaleX = (scaleNominatorX / scaleDenominatorX)
        var scaleY = (scaleNominatorY / scaleDenominatorY)
        var scaledImage = _imageCopyUtil.createImageWH(originalImage, JR.i32(JR.d2i(((scaleX * width)))), JR.i32(JR.d2i(((scaleY * height)))), mutable)
        return scaledImage
    }
    

    scale2(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)
    }
    

    scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable) {
        var width = originalImage.getWidth()
        var height = originalImage.getHeight()
        var scaledImage = _imageCopyUtil.createImageWH(originalImage, JR.i32(JR.d2i(((scaleX * width)))), JR.i32(JR.d2i(((scaleY * height)))), mutable)
        originalImageArray[0] = scaledImage
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/image/ImageCache" for ImageCache
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./ImageCopyUtil" for ImageCopyUtil

