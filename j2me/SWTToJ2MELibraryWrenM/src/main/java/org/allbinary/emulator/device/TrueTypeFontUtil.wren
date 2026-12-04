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
// package org.allbinary.emulator.device

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./TrueTypeFontUtilBase" for TrueTypeFontUtilBase

//TTF
class TrueTypeFontUtil is TrueTypeFontUtilBase {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TrueTypeFontUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  preResourceImageUtil { _preResourceImageUtil }
  preResourceImageUtil=(value) { _preResourceImageUtil = value }
  widthFloatArray { _widthFloatArray }
  widthFloatArray=(value) { _widthFloatArray = value }
  fontImage { _fontImage }
  fontImage=(value) { _fontImage = value }
  widthScale { _widthScale }
  widthScale=(value) { _widthScale = value }

  initFields_TrueTypeFontUtil() {
    _preResourceImageUtil = null
    _widthFloatArray = null
    _fontImage = null
    _widthScale = 0.0
        _preResourceImageUtil = PreResourceImageUtil.getInstance()
        _widthFloatArray = null
        _fontImage = OpenGLESImage.NULL_OPENGL_IMAGE
        
  }
    

    static getInstance() {
        return TrueTypeFontUtil.instance
    }
    

    construct new() {
        super(2)
        initFields_TrueTypeFontUtil()
        if (AvianUtil.isAvian()) {
            _widthFloatArray = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]
        } else {
            _widthFloatArray = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]
        }
        _widthScale = (((this.scale == 2)) ? 1.2 : 1)
    }
    

    getFontBitmapGL(gl, filename, cellSize, basicColor) {
        var jerror0 = Fiber.new {
            if ((_fontImage == OpenGLESImage.NULL_OPENGL_IMAGE)) {
                var canvasStrings = CanvasStrings.getInstance()
                var openGLCapabilities = OpenGLCapabilities.getInstance()
                if ((openGLCapabilities.isTextureSizeValid(1024) && (this.scale == 2))) {
                    var FONT_ATLAS_1024 = "/font_1024.png"
                    var image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_1024))
                    image.setName(canvasStrings.FONT_ATLAS)
                    _fontImage = _preResourceImageUtil.encapsulate(image)
                } else if (openGLCapabilities.isTextureSizeValid(512)) {
                    var FONT_ATLAS_512 = "/font_512.png"
                    var image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512))
                    image.setName(canvasStrings.FONT_ATLAS)
                    _fontImage = _preResourceImageUtil.encapsulate(image)
                } else {
                    var FONT_ATLAS_512 = "/font_512.png"
                    var image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512))
                    image.setName(canvasStrings.FONT_ATLAS)
                    _fontImage = _preResourceImageUtil.encapsulate(image)
                }
                return _fontImage
            } else {
                return _fontImage
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e)
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
    }
    

    saveFontAtlasAsFile() {
        var image = this.getFontBitmap(null, this.cellSize, BasicColorFactory.getInstance().WHITE)
        var imageLoader = ImageLoader.new()
        var width = image.getWidth()
        var height = image.getHeight()
        var pixels = List.filled(JR.i32(width * height), 0)
        image.getRGB(pixels, 0, width, 0, 0, width, height)
        var imageData = ImageData.new(width, height, 32, PaletteData.new(0xFF0000, 0xFF00, 0xFF))
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < pixels.count))) break
            pixels[index] = JR.and(pixels[index], 0xFFFFFF)
            }
        }
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < height))) break
            imageData.setPixels(0, row, width, pixels, JR.i32(row * width))
            }
        }
        imageData.transparentPixel = imageData.getPixel(0, 0)
        imageLoader.data = [imageData]
        imageLoader.save((CommonSeps.getInstance().PERIOD + CanvasStrings.getInstance().FONT_ATLAS), SWT.IMAGE_PNG)
    }
    

    getFontBitmap(filename, cellSize, basicColor) {
        var cellsPerRow2 = (this.CELLS_PER_ROW * 2)
        var cellsPerRow3 = (this.CELLS_PER_ROW * 3)
        var cellsPerRow4 = (this.CELLS_PER_ROW * 4)
        var cellsPerRow5 = (this.CELLS_PER_ROW * 5)
        var cellsPerRow6 = (this.CELLS_PER_ROW * 6)
        var cellsPerRow7 = (this.CELLS_PER_ROW * 7)
        var image = Image.createImage(this.textureSize, this.textureSize)
        var graphics = image.getGraphics()
        graphics.setColor(basicColor.intValue())
        var biggestHeight = 0
        var bounds = Rectangle.new(PointFactory.getInstance().createXY(0, 0), cellSize, cellSize)
        var x = 0
        var y = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < this.size))) break
            this.characterArray[0] = this.pattern.charAt(index)
            this.u_characterWidth[index] = bounds.getMaxX()
            if (((bounds.getMaxY() - bounds.getPoint().getX()) > biggestHeight)) {
                biggestHeight = (bounds.getMaxY() - bounds.getPoint().getX())
            }
            x = (((index % this.CELLS_PER_ROW)) * cellSize)
            x = JR.i32(x + (JR.shr(cellSize, 1)))
            x = JR.i32(x - (JR.shr(this.u_characterWidth[index], 1)))
            y = -(JR.shr(cellSize, 1))
            if ((index >= this.CELLS_PER_ROW)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow2)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow3)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow4)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow5)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow6)) {
                y = JR.i32(y + cellSize)
            }
            if ((index >= cellsPerRow7)) {
                y = JR.i32(y + cellSize)
            }
            y = JR.i32(y + cellSize)
            y = JR.i32(y - (JR.shr(cellSize, 2)))
            graphics.drawChar(this.characterArray[0], x, y, 0)
            }
        }
        return image
    }
    

    getFontWidths(filename, fontSize) {
        var commonStrings = CommonStrings.getInstance()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < this.size))) break
            this.characterArray[0] = this.pattern.charAt(index)
            if ((this.characterArray[0] == " ".bytes[0])) {
                this.u_characterWidth[index] = (JR.idiv(fontSize, 4))
            } else {
                var shortPatternIndex = this.shortPattern.indexOf(this.characterArray[0])
                var w = JR.i32(JR.i32(JR.d2i(((_widthFloatArray[shortPatternIndex] / 75)))) + 19)
                this.u_characterWidth[index] = w
                if (((this.characterArray[0] == ".".bytes[0]) || (this.characterArray[0] == "1".bytes[0]))) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] + 4)
                }
                if (((this.characterArray[0] >= "a".bytes[0]) && (this.characterArray[0] < "k".bytes[0]))) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] - 2)
                }
                if (((this.characterArray[0] >= "k".bytes[0]) && (this.characterArray[0] < "v".bytes[0]))) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] - 4)
                }
                if (((this.characterArray[0] >= "v".bytes[0]) && (this.characterArray[0] < "z".bytes[0]))) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] - 8)
                }
                if ((this.characterArray[0] == "D".bytes[0])) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] - 4)
                }
                if (((this.characterArray[0] >= "A".bytes[0]) && (this.characterArray[0] <= "Z".bytes[0]))) {
                    this.u_characterWidth[index] = (this.u_characterWidth[index] - 2)
                }
            }
            this.u_characterWidth[index] = JR.i32(((this.u_characterWidth[index] * _widthScale)))
            }
        }
        return this.u_characterWidth
    }
}

import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/graphics/ImageData" for ImageData
import "../../../../org/eclipse/swt/graphics/ImageLoader" for ImageLoader
import "../../../../org/eclipse/swt/graphics/PaletteData" for PaletteData
import "../../../../org/allbinary/AvianUtil" for AvianUtil
import "../../../../org/allbinary/data/resource/ResourceUtil" for ResourceUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/CanvasStrings" for CanvasStrings
import "../../../../org/allbinary/graphics/opengles/OpenGLCapabilities" for OpenGLCapabilities
import "../../../../org/allbinary/image/PreResourceImageUtil" for PreResourceImageUtil
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings

