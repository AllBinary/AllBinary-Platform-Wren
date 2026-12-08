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
// package org.allbinary.game.displayable

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/thread/ARunnable" for ARunnable

class RepaintRunnable is ARunnable {
  javaClassName { "org.allbinary.game.displayable.RepaintRunnable" }

  canvas { _canvas }
  canvas=(value) { _canvas = value }

  initZeroes_RepaintRunnable() {
    _canvas = null
  }
  initFields_RepaintRunnable() {
        
  }
    
    construct new(canvas) {
    initZeroes_RepaintRunnable()
        super()
        initFields_RepaintRunnable()
        _canvas = canvas
    }
    

    run() {
        var jerror0 = Fiber.new {
            _canvas.repaint()
            DisplayInfoSingleton.getInstance().process()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            var logUtil = LogUtil.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
        }
    }
}

import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings

