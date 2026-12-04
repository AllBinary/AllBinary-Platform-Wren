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

import "../../../../allbinary_java" for JObject, JException, JR

class ImageSwtRotationUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageSwtRotationUtil.new()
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
  imageUtil { _imageUtil }
  imageUtil=(value) { _imageUtil = value }
  gameFeatureFactory { _gameFeatureFactory }
  gameFeatureFactory=(value) { _gameFeatureFactory = value }
  features { _features }
  features=(value) { _features = value }
  NO_COPY { _NO_COPY }
  NO_COPY=(value) { _NO_COPY = value }

  initFields_ImageSwtRotationUtil() {
    _logUtil = null
    _commonStrings = null
    _imageUtil = null
    _gameFeatureFactory = null
    _features = null
    _NO_COPY = null
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _imageUtil = ImageUtil.getInstance()
        _gameFeatureFactory = GameFeatureFactory.getInstance()
        _features = Features.getInstance()
        _NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
  }
    

    static getInstance() {
        return ImageSwtRotationUtil.instance
    }
    

    construct new() {
    super()
    initFields_ImageSwtRotationUtil()
    }
    

    getRotatedImage(bufferedImage, totalAngle) {
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return bufferedImage
        }
        return bufferedImage
    }
    

    getRotatedImage2(bufferedImage, newBufferedImage, gc, angle) {
        if (!_features.isFeature(_gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            _logUtil.putF(_NO_COPY, this, _commonStrings.CONSTRUCTOR)
            return bufferedImage
        }
        return bufferedImage
    }
    

    rotateImage(originalSwtImage, newSwtImage, gc, totalAngle) {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle)
    }
    

    getRotatedImageSWT(bufferedImage, newSwtImage, gc, totalAngle) {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle)
    }
    

    getRotatedImages(bufferedImage, numberOfFrames, totalAngle) {
        var bufferedImageArray = List.filled(numberOfFrames, null)
        var angle = 0
        var size = bufferedImageArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            angle = JR.i32((JR.idiv(totalAngle, size)) * index)
            bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle)
            }
        }
        return bufferedImageArray
    }
    

    createSpriteImage(bufferedImageArray) {
        var columns = 9
        var rows = 0
        var size = bufferedImageArray.count
        if ((size < columns)) {
            columns = size
        }
        rows = (JR.idiv(size, columns))
        if (((size % columns) != 0)) {
            rows = JR.i32(rows + 1)
        }
        var firstBufferedImage = bufferedImageArray[0]
        var imageData = firstBufferedImage.getImageData()
        var bufferedImage = _imageUtil.create((imageData.width * columns), (imageData.height * rows))
        var gc = GC.new(bufferedImage)
        gc.setAntialias(SWT.ON)
        gc.setInterpolation(SWT.HIGH)
        var columnIndex = 0
        var rowIndex = 0
        var nextBufferedImage = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if (((JR.idiv(index, 9) != 0) && ((index % 9) == 0))) {
                rowIndex = JR.i32(rowIndex + 1)
                columnIndex = 0
            }
            nextBufferedImage = bufferedImageArray[index]
            imageData = nextBufferedImage.getImageData()
            gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, (imageData.width * columnIndex), (imageData.height * rowIndex), imageData.width, imageData.height)
            columnIndex = JR.i32(columnIndex + 1)
            }
        }
        gc.dispose()
        return bufferedImage
    }
}

import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/graphics/GC" for GC
import "../../../../org/eclipse/swt/graphics/ImageData" for ImageData
import "../../../../org/eclipse/swt/graphics/Image" for Image
import "./ImageUtil" for ImageUtil

