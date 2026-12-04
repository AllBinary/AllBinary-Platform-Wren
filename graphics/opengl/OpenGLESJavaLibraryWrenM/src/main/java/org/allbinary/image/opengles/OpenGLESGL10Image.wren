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

import "../../../../allbinary_java" for JObject, JException, JR
import "./OpenGLESImage" for OpenGLESImage

class OpenGLESGL10Image is OpenGLESImage {
  textureVertexFloatBuffer { _textureVertexFloatBuffer }
  textureVertexFloatBuffer=(value) { _textureVertexFloatBuffer = value }
  realOpenGLESImageDraw { _realOpenGLESImageDraw }
  realOpenGLESImageDraw=(value) { _realOpenGLESImageDraw = value }
  openGLESImageDraw { _openGLESImageDraw }
  openGLESImageDraw=(value) { _openGLESImageDraw = value }

  initFields_OpenGLESGL10Image() {
    _textureVertexFloatBuffer = null
    _realOpenGLESImageDraw = null
    _openGLESImageDraw = null
        _textureVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 2)).order(ByteOrder.nativeOrder()).asFloatBuffer()
        _realOpenGLESImageDraw = OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.new(this)
        _openGLESImageDraw = OpenGLESImageDraw.getInstance()
  }
    

    construct new(image, bitmapFactory, textureFactory) {
        super(image, bitmapFactory, textureFactory)
        initFields_OpenGLESGL10Image()
        this.initVertices()
    }
    

    initVertices() {
        _textureVertexFloatBuffer.put(0)
        _textureVertexFloatBuffer.put(1)
        _textureVertexFloatBuffer.put(1)
        _textureVertexFloatBuffer.put(1)
        _textureVertexFloatBuffer.put(0)
        _textureVertexFloatBuffer.put(0)
        _textureVertexFloatBuffer.put(1)
        _textureVertexFloatBuffer.put(0)
        _textureVertexFloatBuffer.rewind()
    }
    

    set(gl) {
        var gl10 = gl
        if (super.initTexture(gl10)) {
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl10.glDisable(GL10.GL_TEXTURE_2D)
            _openGLESImageDraw = _realOpenGLESImageDraw
            OpenGLLogUtil.getInstance().logError(gl10, this)
        }
    }
    

    drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        _openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z)
    }
    

    draw(gl, x, y, z) {
        _openGLESImageDraw.draw(gl, x, y, z)
    }
}

import "../../../../java/nio/ByteBuffer" for ByteBuffer
import "../../../../java/nio/ByteOrder" for ByteOrder
import "../../../../java/nio/FloatBuffer" for FloatBuffer
import "../../../../javax/microedition/khronos/opengles/GL" for GL
import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" for OpenGLLogUtil
import "../../../../org/allbinary/opengles/GLUtil" for GLUtil
import "../../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory" for PlatformBitmapBaseFactory
import "../../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory" for PlatformTextureBaseFactory
import "./OpenGLESImageDraw" for OpenGLESImageDraw
import "./OpenGLESImageProperties" for OpenGLESImageProperties
import "./OpenGLESImageProcessor" for OpenGLESImageProcessor

class OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 is OpenGLESImageDraw {
  jouter { _jouter }
  jouter=(value) { _jouter = value }
  glUtil { _glUtil }
  glUtil=(value) { _glUtil = value }
  displayInfoSingleton { _displayInfoSingleton }
  displayInfoSingleton=(value) { _displayInfoSingleton = value }
  textureVertexFloatBuffer { _textureVertexFloatBuffer }
  textureVertexFloatBuffer=(value) { _textureVertexFloatBuffer = value }
  regionTextureRectangleFloatArray { _regionTextureRectangleFloatArray }
  regionTextureRectangleFloatArray=(value) { _regionTextureRectangleFloatArray = value }
  regionTextureVertexFloatBuffer { _regionTextureVertexFloatBuffer }
  regionTextureVertexFloatBuffer=(value) { _regionTextureVertexFloatBuffer = value }
  regionRectangleFloatArray { _regionRectangleFloatArray }
  regionRectangleFloatArray=(value) { _regionRectangleFloatArray = value }
  regionRectangleVertexFloatBuffer { _regionRectangleVertexFloatBuffer }
  regionRectangleVertexFloatBuffer=(value) { _regionRectangleVertexFloatBuffer = value }
  openGLESImageProperties { _openGLESImageProperties }
  openGLESImageProperties=(value) { _openGLESImageProperties = value }

  initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon64mageDraw_1() {
    _jouter = null
    _glUtil = null
    _displayInfoSingleton = null
    _textureVertexFloatBuffer = null
    _regionTextureRectangleFloatArray = null
    _regionTextureVertexFloatBuffer = null
    _regionRectangleFloatArray = null
    _regionRectangleVertexFloatBuffer = null
    _openGLESImageProperties = null
            
            
            
            
            
            
            
            
            
  }
        

        construct new(jouter) {
            super()
            initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon64mageDraw_1()
            _jouter = jouter
            _glUtil = GLUtil.getInstance()
            _displayInfoSingleton = DisplayInfoSingleton.getInstance()
            _textureVertexFloatBuffer = jouter.textureVertexFloatBuffer
            _regionTextureRectangleFloatArray = List.filled(8, 0.0)
            _regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 2)).order(ByteOrder.nativeOrder()).asFloatBuffer()
            _regionRectangleFloatArray = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
            _regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 3)).order(ByteOrder.nativeOrder()).asFloatBuffer()
            _openGLESImageProperties = jouter.openGLESImageProperties
        }
        

        drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
            var imageWidth = _jouter.getWidth()
            var imageHeight = _jouter.getHeight()
            _regionRectangleFloatArray[7] = viewHeight
            _regionRectangleFloatArray[1] = (_regionRectangleFloatArray[7] - height)
            _regionRectangleFloatArray[3] = width
            _regionRectangleFloatArray[4] = _regionRectangleFloatArray[1]
            _regionRectangleFloatArray[9] = _regionRectangleFloatArray[3]
            _regionRectangleFloatArray[10] = _regionRectangleFloatArray[7]
            _regionTextureRectangleFloatArray[0] = (x_src / imageWidth)
            _regionTextureRectangleFloatArray[1] = (((y_src + height)) / imageHeight)
            _regionTextureRectangleFloatArray[2] = (((x_src + width)) / imageWidth)
            _regionTextureRectangleFloatArray[3] = _regionTextureRectangleFloatArray[1]
            _regionTextureRectangleFloatArray[4] = _regionTextureRectangleFloatArray[0]
            _regionTextureRectangleFloatArray[5] = (y_src / imageHeight)
            _regionTextureRectangleFloatArray[6] = _regionTextureRectangleFloatArray[2]
            _regionTextureRectangleFloatArray[7] = _regionTextureRectangleFloatArray[5]
            var u_center = (((_regionTextureRectangleFloatArray[0] + _regionTextureRectangleFloatArray[2])) / 2.0)
            var v_center = (((_regionTextureRectangleFloatArray[5] + _regionTextureRectangleFloatArray[1])) / 2.0)
            _glUtil.rotateUVs(_regionTextureRectangleFloatArray, -_openGLESImageProperties.angle, u_center, v_center)
            gl.glPushMatrix()
            var imageProcessor = _jouter.imageProcessor
            _jouter.openGLESImageTranslate.translate(gl, _jouter, x, -y)
            imageProcessor.scale(gl, _openGLESImageProperties.scaleX, _openGLESImageProperties.scaleY)
            imageProcessor.colorMask(gl, _openGLESImageProperties.redf, _openGLESImageProperties.greenf, _openGLESImageProperties.bluef, _openGLESImageProperties.alphaf)
            _jouter.openGLESImageTranslate.translate2(gl, _jouter)
            _regionRectangleVertexFloatBuffer.put(_regionRectangleFloatArray)
            _glUtil.position(_regionRectangleVertexFloatBuffer, 0)
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, _regionRectangleVertexFloatBuffer)
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glEnable(GL10.GL_TEXTURE_2D)
            gl.glBindTexture(GL10.GL_TEXTURE_2D, _openGLESImageProperties.textureID)
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            _regionTextureVertexFloatBuffer.put(_regionTextureRectangleFloatArray)
            _glUtil.position(_regionTextureVertexFloatBuffer, 0)
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, _regionTextureVertexFloatBuffer)
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            gl.glDisable(GL10.GL_TEXTURE_2D)
            gl.glPopMatrix()
        }
        

        draw(gl, x, y, z) {
            var width = _jouter.getWidth()
            var height = _jouter.getHeight()
            _regionRectangleFloatArray[7] = _displayInfoSingleton.getLastHeight()
            _regionRectangleFloatArray[1] = (_regionRectangleFloatArray[7] - height)
            _regionRectangleFloatArray[3] = width
            _regionRectangleFloatArray[4] = _regionRectangleFloatArray[1]
            _regionRectangleFloatArray[9] = _regionRectangleFloatArray[3]
            _regionRectangleFloatArray[10] = _regionRectangleFloatArray[7]
            _regionTextureRectangleFloatArray[0] = 0
            _regionTextureRectangleFloatArray[1] = 1
            _regionTextureRectangleFloatArray[2] = 1
            _regionTextureRectangleFloatArray[3] = 1
            _regionTextureRectangleFloatArray[4] = 0
            _regionTextureRectangleFloatArray[5] = 0
            _regionTextureRectangleFloatArray[6] = 1
            _regionTextureRectangleFloatArray[7] = 0
            gl.glPushMatrix()
            _jouter.openGLESImageTranslate.translate(gl, _jouter, x, -y)
            var imageProcessor = _jouter.imageProcessor
            imageProcessor.scale(gl, _openGLESImageProperties.scaleX, _openGLESImageProperties.scaleY)
            imageProcessor.colorMask(gl, _openGLESImageProperties.redf, _openGLESImageProperties.greenf, _openGLESImageProperties.bluef, _openGLESImageProperties.alphaf)
            _jouter.openGLESImageTranslate.translate2(gl, _jouter)
            _regionRectangleVertexFloatBuffer.put(_regionRectangleFloatArray)
            _glUtil.position(_regionRectangleVertexFloatBuffer, 0)
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, _regionRectangleVertexFloatBuffer)
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glEnable(GL10.GL_TEXTURE_2D)
            gl.glBindTexture(GL10.GL_TEXTURE_2D, _openGLESImageProperties.textureID)
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            _glUtil.rotateUVs(_regionTextureRectangleFloatArray, -_openGLESImageProperties.angle, 0.5, 0.5)
            _glUtil.position(_textureVertexFloatBuffer, 0)
            _textureVertexFloatBuffer.put(_regionTextureRectangleFloatArray)
            _glUtil.position(_textureVertexFloatBuffer, 0)
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, _textureVertexFloatBuffer)
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            gl.glDisable(GL10.GL_TEXTURE_2D)
            gl.glPopMatrix()
        }
}

