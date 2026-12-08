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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../org/allbinary/image/ImageCache" for ImageCache

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCache is ImageCache {
  javaClassName { "org.allbinary.image.opengles.OpenGLImageCache" }

  static NULL_IMAGE_CACHE { ImageCache.NULL_IMAGE_CACHE }
  static NULL_IMAGE_CACHE=(v) { ImageCache.NULL_IMAGE_CACHE = v }
  imageCache { _imageCache }
  imageCache=(value) { _imageCache = value }
  preResourceImageUtil { _preResourceImageUtil }
  preResourceImageUtil=(value) { _preResourceImageUtil = value }
  gl { _gl }
  gl=(value) { _gl = value }
  lock { _lock }
  lock=(value) { _lock = value }
  list { _list }
  list=(value) { _list = value }
  renderer { _renderer }
  renderer=(value) { _renderer = value }

  initZeroes_OpenGLImageCache() {
    _imageCache = null
    _preResourceImageUtil = null
    _gl = null
    _lock = null
    _list = null
    _renderer = null
  }
  initFields_OpenGLImageCache() {
        _imageCache = ImageCacheFactory.getInstance()
        _preResourceImageUtil = PreResourceImageUtil.getInstance()
        _gl = NullGL10.NULL_GL10
        _lock = SynchObject.new()
        _list = BasicArrayListD.new()
        _renderer = AllBinaryRendererBase3.new()
  }
    
    construct new() {
    initZeroes_OpenGLImageCache()
        super()
        initFields_OpenGLImageCache()
    }
    

    addListener(renderer) {
        _renderer = renderer
    }
    

    update(gl) {
        _gl = gl
        if (true) {
            if (true) {
                var index = JR.i32(_list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var openGLESImage = (_list.objectArray[index])
                if ((openGLESImage != OpenGLESImage.NULL_OPENGL_IMAGE)) {
                    openGLESImage.set(gl)
                }
                }
            }
        }
    }
    

    createImage(caller, width, height) {
        var textureSize = width
        if ((height > width)) {
            textureSize = height
        }
        while ((((textureSize % 4)) != 0)) {
            textureSize = JR.i32(textureSize + 1)
        }
        width = textureSize
        height = textureSize
        var image2 = _imageCache.get(caller, width, height)
        var image = _preResourceImageUtil.encapsulate(image2)
        if (true) {
            if ((image != NullImage.NULL_IMAGE)) {
                _list.add(image)
            }
        }
        return image
    }
    

    createImageFromInputStream(key, inputStream) {
        var cachedImage = _imageCache.getWithKey(key)
        var image = _preResourceImageUtil.encapsulate(cachedImage)
        if (true) {
            if ((image != NullImage.NULL_IMAGE)) {
                _list.add(image)
            }
        }
        return image
    }
    

    getGlP() {
        return _gl
    }
    

    init(image) {
        var jerror0 = Fiber.new {
            if (true) {
                if (_list.contains(image)) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
                _list.add(image)
            }
            _renderer.add(image)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)
        }
    }
}

import "../../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../../org/allbinary/device/NullGL10" for NullGL10
import "../../../../org/allbinary/graphics/opengles/renderer/AllBinaryRendererBase3" for AllBinaryRendererBase3
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/image/PreResourceImageUtil" for PreResourceImageUtil
import "../../../../org/allbinary/thread/SynchObject" for SynchObject
import "./OpenGLESImage" for OpenGLESImage

