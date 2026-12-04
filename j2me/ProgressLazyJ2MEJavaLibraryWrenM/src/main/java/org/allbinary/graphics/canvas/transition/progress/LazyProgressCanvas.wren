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
// package org.allbinary.graphics.canvas.transition.progress

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./ProgressCanvas" for ProgressCanvas

class LazyProgressCanvas is ProgressCanvas {

  initFields_LazyProgressCanvas() {
  }
    

    construct new(title, backgroundBasicColor, foregroundBasicColor) {
        super(title, backgroundBasicColor, foregroundBasicColor)
    }
    

    start() {
        super.start()
        this.hasPainted = false
    }
    

    end() {
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
            this.endActual()
            this.paintable = this.GAUGE_PAINTABLE
            ImageCacheFactory.getInstance().runTask()
            ImageCacheFactory.getInstance().progressEnded()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME)
        }
    }
    

    inGame() {
        this.inGameProcessor = Processor.getInstance()
    }
    

    endFromInitialLazyLoadingComplete() {
        super.endFromInitialLazyLoadingComplete()
        this.paintable = NullPaintable.getInstance()
    }
    

    endIfPaintedSinceStart() {
        if (((this.paintable == this.GAUGE_PAINTABLE) && this.hasPainted)) {
            this.endFromInitialLazyLoadingComplete()
        }
    }
}

import "../../../../../../org/allbinary/canvas/Processor" for Processor
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory

