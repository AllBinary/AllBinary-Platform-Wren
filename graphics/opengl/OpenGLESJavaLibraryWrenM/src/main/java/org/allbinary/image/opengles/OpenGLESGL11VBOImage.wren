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

//This is not actually VBO impl
class OpenGLESGL11VBOImage is OpenGLESImage {
  glUtil { _glUtil }
  glUtil=(value) { _glUtil = value }
  textureVertexFloatBuffer { _textureVertexFloatBuffer }
  textureVertexFloatBuffer=(value) { _textureVertexFloatBuffer = value }
  regionRectangleFloatArray { _regionRectangleFloatArray }
  regionRectangleFloatArray=(value) { _regionRectangleFloatArray = value }
  regionRectangleVertexFloatBuffer { _regionRectangleVertexFloatBuffer }
  regionRectangleVertexFloatBuffer=(value) { _regionRectangleVertexFloatBuffer = value }
  regionTextureRectangleFloatArray { _regionTextureRectangleFloatArray }
  regionTextureRectangleFloatArray=(value) { _regionTextureRectangleFloatArray = value }
  regionTextureVertexFloatBuffer { _regionTextureVertexFloatBuffer }
  regionTextureVertexFloatBuffer=(value) { _regionTextureVertexFloatBuffer = value }

  initFields_OpenGLESGL11VBOImage() {
    _glUtil = null
    _textureVertexFloatBuffer = null
    _regionRectangleFloatArray = null
    _regionRectangleVertexFloatBuffer = null
    _regionTextureRectangleFloatArray = null
    _regionTextureVertexFloatBuffer = null
        _glUtil = GLUtil.getInstance()
        _textureVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 2)).order(ByteOrder.nativeOrder()).asFloatBuffer()
        _regionRectangleFloatArray = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
        _regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 3)).order(ByteOrder.nativeOrder()).asFloatBuffer()
        _regionTextureRectangleFloatArray = List.filled(8, 0.0)
        _regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(JR.i32(JR.i32(4 * 4) * 2)).order(ByteOrder.nativeOrder()).asFloatBuffer()
  }
    

    construct new(image, bitmapFactory, textureFactory) {
        super(image, bitmapFactory, textureFactory)
        initFields_OpenGLESGL11VBOImage()
        this.initVertices()
        _regionRectangleVertexFloatBuffer.put(FloatBuffer.wrap(_regionRectangleFloatArray))
        _regionTextureVertexFloatBuffer.put(FloatBuffer.wrap(_regionTextureRectangleFloatArray))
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
            OpenGLLogUtil.getInstance().logError(gl10, this)
        }
    }
    

    drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        _regionRectangleFloatArray[0] = x
        _regionRectangleFloatArray[7] = JR.i32(viewHeight - y)
        _regionRectangleFloatArray[1] = (_regionRectangleFloatArray[7] - height)
        _regionRectangleFloatArray[3] = (x + width)
        _regionRectangleFloatArray[4] = _regionRectangleFloatArray[1]
        _regionRectangleFloatArray[6] = x
        _regionRectangleFloatArray[9] = _regionRectangleFloatArray[3]
        _regionRectangleFloatArray[10] = _regionRectangleFloatArray[7]
        _regionTextureRectangleFloatArray[0] = (x_src / this.getWidth())
        _regionTextureRectangleFloatArray[1] = (((y_src + height)) / this.getHeight())
        _regionTextureRectangleFloatArray[2] = (((x_src + width)) / this.getWidth())
        _regionTextureRectangleFloatArray[3] = _regionTextureRectangleFloatArray[1]
        _regionTextureRectangleFloatArray[4] = _regionTextureRectangleFloatArray[0]
        _regionTextureRectangleFloatArray[5] = (y_src / this.getHeight())
        _regionTextureRectangleFloatArray[6] = _regionTextureRectangleFloatArray[2]
        _regionTextureRectangleFloatArray[7] = _regionTextureRectangleFloatArray[5]
        _glUtil.position(_regionRectangleVertexFloatBuffer, 0)
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, _regionRectangleVertexFloatBuffer)
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        _glUtil.position(_regionTextureVertexFloatBuffer, 0)
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, _regionTextureVertexFloatBuffer)
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        gl.glDisable(GL10.GL_TEXTURE_2D)
    }
    

    draw(gl, x, y, z) {
        _regionRectangleFloatArray[0] = x
        _regionRectangleFloatArray[7] = ((DisplayInfoSingleton.getInstance().getLastHeight() - y))
        _regionRectangleFloatArray[1] = (_regionRectangleFloatArray[7] - this.getHeight())
        _regionRectangleFloatArray[3] = ((x + this.getWidth()))
        _regionRectangleFloatArray[4] = _regionRectangleFloatArray[1]
        _regionRectangleFloatArray[6] = x
        _regionRectangleFloatArray[9] = _regionRectangleFloatArray[3]
        _regionRectangleFloatArray[10] = _regionRectangleFloatArray[7]
        _glUtil.position(_regionRectangleVertexFloatBuffer, 0)
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, _regionRectangleVertexFloatBuffer)
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        _glUtil.position(_textureVertexFloatBuffer, 0)
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, _textureVertexFloatBuffer)
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        gl.glDisable(GL10.GL_TEXTURE_2D)
    }
}

import "../../../../java/nio/ByteBuffer" for ByteBuffer
import "../../../../java/nio/ByteOrder" for ByteOrder
import "../../../../java/nio/FloatBuffer" for FloatBuffer
import "../../../../javax/microedition/khronos/opengles/GL" for GL
import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" for OpenGLLogUtil
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/opengles/GLUtil" for GLUtil
import "../../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory" for PlatformBitmapBaseFactory
import "../../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory" for PlatformTextureBaseFactory

