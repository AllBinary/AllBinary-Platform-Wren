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

class ImageUtil is JObject {
  javaClassName { "org.allbinary.media.image.ImageUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageUtil.new()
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
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  IIOIMAGE_POOL_NAME { _IIOIMAGE_POOL_NAME }
  IIOIMAGE_POOL_NAME=(value) { _IIOIMAGE_POOL_NAME = value }
  CREATE_BUFFERED_IMAGE { _CREATE_BUFFERED_IMAGE }
  CREATE_BUFFERED_IMAGE=(value) { _CREATE_BUFFERED_IMAGE = value }

  initZeroes_ImageUtil() {
    _logUtil = null
    _commonStrings = null
    _commonSeps = null
    _IIOIMAGE_POOL_NAME = null
    _CREATE_BUFFERED_IMAGE = null
  }
  initFields_ImageUtil() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME"
        _CREATE_BUFFERED_IMAGE = "createBufferedImage"
  }
    

    static getInstance() {
        return ImageUtil.instance
    }
    
    construct new() {
    initZeroes_ImageUtil()
        super()
        initFields_ImageUtil()
        var jerror0 = Fiber.new {
            _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
        }
    }
    

    create(width, height) {
        var display = BareMain.shell.getDisplay()
        return Image.new(display, width, height)
    }
    

    createBufferedImage(bufferedImageArray, percent, scale) {
        var size = bufferedImageArray.count
        var scaledBufferedImageArray = List.filled(size, null)
        var bufferedImage = null
        var imageData = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            bufferedImage = bufferedImageArray[index]
            imageData = bufferedImage.getImageData()
            var newWidth = (JR.idiv(JR.i32(imageData.width * percent), 100))
            var newHeight = (JR.idiv(JR.i32(imageData.height * percent), 100))
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
            }
        }
        return scaledBufferedImageArray
    }
    

    createBufferedImage2(bufferedImageArray, percent, scale) {
        var size = bufferedImageArray.count
        var scaledBufferedImageArray = List.filled(size, null)
        var bufferedImage = null
        var imageData = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            bufferedImage = bufferedImageArray[index]
            imageData = bufferedImage.getImageData()
            var newWidth = JR.i32(JR.d2i(((imageData.width * percent))))
            var newHeight = JR.i32(JR.d2i(((imageData.height * percent))))
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
            }
        }
        return scaledBufferedImageArray
    }
    

    createBufferedImage3(bufferedImageArray, width, height, scale) {
        var size = bufferedImageArray.count
        var scaledBufferedImageArray = List.filled(size, null)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale)
            }
        }
        return scaledBufferedImageArray
    }
    

    createBufferedImage4(bufferedImage, newWidth, newHeight) {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true)
    }
    

    createBufferedImage5(bufferedImage, newWidth, newHeight, scale) {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false)
    }
    

    createBufferedImage6(bufferedImage, newWidth, newHeight, scale, allowTranslate) {
        var imageData = bufferedImage.getImageData()
        var width = imageData.width
        var height = imageData.height
        var d_newWidth = newWidth
        var d_newHeight = newHeight
        var widthRatio = (d_newWidth / width)
        var heightRatio = (d_newHeight / height)
        var ratioX = 1.0
        var ratioY = 1.0
        if (scale) {
            ratioX = widthRatio
            ratioY = heightRatio
        }
        _logUtil.putF(JR.objectString(StringMaker.new().appendfloat(width).append(_commonSeps.FORWARD_SLASH).appendfloat(height).append(_commonSeps.COLON).appendint(newWidth).append(_commonSeps.FORWARD_SLASH).appendint(newHeight).append(_commonSeps.COLON).appendfloat(widthRatio).append(_commonSeps.FORWARD_SLASH).appendfloat(heightRatio)), this, _CREATE_BUFFERED_IMAGE)
        var dx = 0
        var dy = 0
        if ((!scale && allowTranslate)) {
            dx = (((newWidth - width)) / 2)
            dy = (((newHeight - height)) / 2)
            _logUtil.putF(JR.objectString(StringMaker.new().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy)), this, _CREATE_BUFFERED_IMAGE)
        }
        var newBufferedImage = Image.new(BareMain.shell.getDisplay(), newWidth, newHeight)
        var gc = GC.new(newBufferedImage)
        var affineTransform = Transform.new(gc.getDevice())
        affineTransform.scale(ratioX, ratioY)
        affineTransform.translate(dx, dy)
        gc.setTransform(affineTransform)
        gc.setAntialias(SWT.ON)
        gc.setInterpolation(SWT.HIGH)
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight)
        gc.dispose()
        return newBufferedImage
    }
    

    drawTransformedImage(image, parent, dx, dy, width, height) {
        var imageCanvas = Canvas.new(parent, SWT.NONE)
        imageCanvas.addPaintListener(ImageUtil_ImageUtil_Anon_drawTransformedImage_1.new(dx, dy, image, width, height))
        return imageCanvas
    }
    

    toString(bufferedImage) {
        var commonLabels = CommonLabels.getInstance()
        var stringBuffer = StringMaker.new()
        var imageData = bufferedImage.getImageData()
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ")
        stringBuffer.append(commonLabels.WIDTH_LABEL)
        stringBuffer.appendint(imageData.width)
        stringBuffer.append(commonLabels.HEIGHT_LABEL)
        stringBuffer.appendint(imageData.height)
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(imageData.type)
        return JR.objectString(stringBuffer)
    }
}

import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/widgets/Canvas" for Canvas
import "../../../../org/eclipse/swt/graphics/GC" for GC
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../org/eclipse/swt/events/PaintListener" for PaintListener
import "../../../../org/eclipse/swt/graphics/Transform" for Transform
import "../../../../org/microemu/app/BareMain" for BareMain
import "../../../../org/eclipse/swt/graphics/Image" for Image

class ImageUtil_ImageUtil_Anon_drawTransformedImage_1 is PaintListener {
  javaClassName { "org.allbinary.media.image.ImageUtil_ImageUtil_Anon_drawTransformedImage_1" }

  dx { _dx }
  dx=(value) { _dx = value }
  dy { _dy }
  dy=(value) { _dy = value }
  image { _image }
  image=(value) { _image = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }

  initZeroes_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
    _dx = 0
    _dy = 0
    _image = null
    _width = 0
    _height = 0
  }
  initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
            
            
            
            
            
  }
        
        construct new(dx, dy, image, width, height) {
    initZeroes_ImageUtil_ImageUtil_Anon_drawTransformedImage_1()
            super()
            initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1()
            _dx = dx
            _dy = dy
            _image = image
            _width = width
            _height = height
        }
        

        paintControl(event) {
            var gc = event.gc
            var affineTransform = Transform.new(gc.getDevice())
            affineTransform.translate(_dx, _dy)
            gc.setAntialias(SWT.ON)
            gc.setInterpolation(SWT.HIGH)
            gc.drawImage(_image, 0, 0, _image.getBounds().width, _image.getBounds().height, 0, 0, _width, _height)
        }
}

