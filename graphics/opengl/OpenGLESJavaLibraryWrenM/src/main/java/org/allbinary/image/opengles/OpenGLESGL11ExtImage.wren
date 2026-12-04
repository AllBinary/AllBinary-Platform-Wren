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
// package org.allbinary.image.opengles

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./OpenGLESImage" for OpenGLESImage

//Many devices don't support this even though it is supposed to
class OpenGLESGL11ExtImage is OpenGLESImage {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  a { _a }
  a=(value) { _a = value }
  rectangle { _rectangle }
  rectangle=(value) { _rectangle = value }

  initFields_OpenGLESGL11ExtImage() {
    _logUtil = null
    _a = 0
    _rectangle = null
        _logUtil = LogUtil.getInstance()
        _a = 0
        
  }
    

    construct new(image, bitmapFactory, textureFactory) {
        super(image, bitmapFactory, textureFactory)
        initFields_OpenGLESGL11ExtImage()
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
        _rectangle = [0, this.getHeight(), this.getWidth(), -this.getHeight()]
    }
    

    onDisplayChangeEvent(displayChangeEvent) {
        var jerror0 = Fiber.new {
            _logUtil.putF(this.commonStrings.START, this, "onResize")
            _a = (DisplayInfoSingleton.getInstance().getLastHeight() - this.getHeight())
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            _logUtil.put(this.commonStrings.EXCEPTION, this, "onResize", e)
        }
    }
    

    set(gl) {
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
        var gl11 = gl
        if (super.initTexture(gl11)) {
            this.textureFactory.load(gl11, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl11.glTexParameteriv(GL10.GL_TEXTURE_2D, GL11Ext.GL_TEXTURE_CROP_RECT_OES, _rectangle, 0)
            gl11.glDisable(GL10.GL_TEXTURE_2D)
            OpenGLLogUtil.getInstance().logError(gl11, this)
        }
    }
    

    draw(gl, x, y, z) {
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        var gl11Ext = gl
        gl11Ext.glDrawTexfOES(x, (JR.i32(_a - y)), z, this.getWidth(), this.getHeight())
        gl.glDisable(GL10.GL_TEXTURE_2D)
    }
}

import "../../../../javax/microedition/khronos/opengles/GL" for GL
import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/khronos/opengles/GL11" for GL11
import "../../../../javax/microedition/khronos/opengles/GL11Ext" for GL11Ext
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/displayable/event/DisplayChangeEvent" for DisplayChangeEvent
import "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" for OpenGLLogUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory" for PlatformBitmapBaseFactory
import "../../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory" for PlatformTextureBaseFactory

