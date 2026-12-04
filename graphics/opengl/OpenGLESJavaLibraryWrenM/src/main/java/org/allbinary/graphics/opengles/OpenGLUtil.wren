// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class OpenGLUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLUtil.new()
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
  renderStrings { _renderStrings }
  renderStrings=(value) { _renderStrings = value }
  canvasStrings { _canvasStrings }
  canvasStrings=(value) { _canvasStrings = value }
  displayInfoSingleton { _displayInfoSingleton }
  displayInfoSingleton=(value) { _displayInfoSingleton = value }
  preResourceImageUtil { _preResourceImageUtil }
  preResourceImageUtil=(value) { _preResourceImageUtil = value }
  lockObject { _lockObject }
  lockObject=(value) { _lockObject = value }
  anyType { _anyType }
  anyType=(value) { _anyType = value }
  list { _list }
  list=(value) { _list = value }
  runnableList { _runnableList }
  runnableList=(value) { _runnableList = value }
  created { _created }
  created=(value) { _created = value }
  surfaceCreatedAndInitialized { _surfaceCreatedAndInitialized }
  surfaceCreatedAndInitialized=(value) { _surfaceCreatedAndInitialized = value }

  initFields_OpenGLUtil() {
    _logUtil = null
    _commonStrings = null
    _renderStrings = null
    _canvasStrings = null
    _displayInfoSingleton = null
    _preResourceImageUtil = null
    _lockObject = null
    _anyType = null
    _list = null
    _runnableList = null
    _created = false
    _surfaceCreatedAndInitialized = false
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _renderStrings = RendererStrings.getInstance()
        _canvasStrings = CanvasStrings.getInstance()
        _displayInfoSingleton = DisplayInfoSingleton.getInstance()
        _preResourceImageUtil = PreResourceImageUtil.getInstance()
        _lockObject = SynchObject.new()
        _anyType = SynchObject.new()
        _list = BasicArrayListD.new()
        _runnableList = BasicArrayListD.new()
        _created = false
        _surfaceCreatedAndInitialized = false
  }

  construct new() {
    super()
    initFields_OpenGLUtil()
  }
    

    static getInstance() {
        return OpenGLUtil.instance
    }
    

    onSurfaceCreated(gl) {
        var jerror0 = Fiber.new {
            if (!_created) {
                _created = true
                PreLogUtil.put(JR.str(CommonLabels.getInstance().START_LABEL) + OpenGLCapabilities.getInstance().toString(), this, _renderStrings.ON_SURFACE_CREATED)
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            _logUtil.put(_commonStrings.EXCEPTION, this, _renderStrings.ON_SURFACE_CREATED, e)
        }
    }
    

    onSurfaceCreated(gl, loadTextures) {
        var jerror1 = Fiber.new {
            loadTextures.load(gl)
            OpenGLLogUtil.getInstance().logError(gl)
        }.try()
        if (jerror1 != null) {
            var e = jerror1
            _logUtil.put(_commonStrings.EXCEPTION, this, _renderStrings.ON_SURFACE_CREATED, e)
        }
    }
    

    onSurfaceChanged(gl, graphics) {
        if (!_surfaceCreatedAndInitialized) {
            graphics.init()
            _surfaceCreatedAndInitialized = true
        }
        graphics.update()
        var progressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.update(graphics)
        (OpenGLImageCacheFactory.getInstance()).update(gl)
        this.processRunnables()
        this.set(gl)
    }
    

    addImage(image) {
        var encapsulateImage = _preResourceImageUtil.encapsulate(image)
        if ((encapsulateImage != image)) {
            if (true) {
                _list.add(encapsulateImage)
            }
            return encapsulateImage
        }
        return image
    }
    

    clear() {
        if (true) {
            _list.clear()
        }
    }
    

    addRunnable(runnable) {
        if (true) {
            if (!_runnableList.contains(runnable)) {
                _runnableList.add(runnable)
                _displayInfoSingleton.add(_canvasStrings.SCALED_IMAGES)
            }
        }
    }
    

    processRunnables() {
        if (true) {
            var runnable = null
            var size = _runnableList.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                runnable = _runnableList.get(index)
                runnable.run()
                }
            }
            _runnableList.clear()
        }
    }
    

    set(gl) {
        var size = _list.size()
        var image = null
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 < size))) break
            image = _list.get(index2)
            image.set(gl)
            }
        }
    }
}

import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/device/LoadTextures" for LoadTextures
import "../../../../org/allbinary/device/OpenGLESGraphics" for OpenGLESGraphics
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" for ProgressCanvas
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/graphics/displayable/CanvasStrings" for CanvasStrings
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/opengles/renderer/RendererStrings" for RendererStrings
import "../../../../org/allbinary/image/PreResourceImageUtil" for PreResourceImageUtil
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/image/opengles/OpenGLImageCache" for OpenGLImageCache
import "../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory" for OpenGLImageCacheFactory
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/thread/SynchObject" for SynchObject
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../java/lang/Runnable" for Runnable
import "./OpenGLCapabilities" for OpenGLCapabilities
import "./OpenGLLogUtil" for OpenGLLogUtil

