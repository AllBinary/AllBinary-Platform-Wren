/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.thread

import "../../../allbinary_java" for JObject, JException, JR, Exception
import "./BaseImageLoadingProcessor" for BaseImageLoadingProcessor

class ConcurrentImageLoadingProcessor is BaseImageLoadingProcessor {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  runnable { _runnable }
  runnable=(value) { _runnable = value }

  initFields_ConcurrentImageLoadingProcessor() {
    _logUtil = null
    _runnable = null
        _logUtil = LogUtil.getInstance()
        
  }
    

    construct new(imageCache) {
    super()
    initFields_ConcurrentImageLoadingProcessor()
        _runnable = ConcurrentImageLoadingProcessor_ImageCacheRunnable.new(imageCache)
    }
    

    runTask() {
        if (!_runnable.isRunning()) {
            ImageThreadPool.getInstance().runTask(_runnable)
        }
    }
}

import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" for ProgressCanvas
import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../org/allbinary/image/ImageCache" for ImageCache
import "../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./ABRunnable" for ABRunnable
import "./ImageThreadPool" for ImageThreadPool

class ConcurrentImageLoadingProcessor_ImageCacheRunnable is ABRunnable {
  imageCache { _imageCache }
  imageCache=(value) { _imageCache = value }

  initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable() {
    _imageCache = null
            
  }
        

        construct new(imageCache) {
    super()
    initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable()
            _imageCache = imageCache
        }
        

        run() {
            var logUtil = LogUtil.getInstance()
            var jerror0 = Fiber.new {
                this.setRunning(true)
                _imageCache.waitForLoadNow()
                _imageCache.loadImages()
                _imageCache.loadRemainingAnimations()
                this.setRunning(false)
                var progressCanvas = ProgressCanvasFactory.getInstance()
                if (!progressCanvas.inProgress) {
                    progressCanvas.endFromInitialLazyLoadingComplete()
                }
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                this.setRunning(false)
                var commonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            }
        }
}

