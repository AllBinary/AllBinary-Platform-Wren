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
// package org.allbinary.game.score.displayable

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/thread/ARunnable" for ARunnable

class HighScoreRunnable is ARunnable {
  javaClassName { "org.allbinary.game.score.displayable.HighScoreRunnable" }

  highScoresCanvas { _highScoresCanvas }
  highScoresCanvas=(value) { _highScoresCanvas = value }

  initZeroes_HighScoreRunnable() {
    _highScoresCanvas = null
  }
  initFields_HighScoreRunnable() {
        
  }
    
    construct new(highScoresCanvas) {
    initZeroes_HighScoreRunnable()
        super()
        initFields_HighScoreRunnable()
        _highScoresCanvas = highScoresCanvas
    }
    

    run() {
        var commonStrings = CommonStrings.getInstance()
        var logUtil = LogUtil.getInstance()
        var highScoresCanvas = _highScoresCanvas
        var jerror0 = Fiber.new {
            var isHTML = J2MEUtil.isHTML()
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
                highScoresCanvas.hasPainted = false
            }
            var stringMaker = StringMaker.new()
            var systemWrapper = ABSystemWrapper.getInstance()
            var currentTimeMillis = systemWrapper.currentTimeMillis()
            logUtil.putF(JR.objectString(stringMaker.append("HighScoresCanvas - Request repaint to be sure: ").appendlong(currentTimeMillis)), this, commonStrings.RUN)
            highScoresCanvas.repaintBehavior.onChangeRepaint(highScoresCanvas)
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
            }
            stringMaker.delete(0, JR.length(stringMaker))
            logUtil.putF(JR.objectString(stringMaker.append("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong(currentTimeMillis)), this, commonStrings.RUN)
            highScoresCanvas.executeUpdate()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
        }
    }
}

import "../../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../../org/allbinary/logic/ABSystemWrapper" for ABSystemWrapper
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./HighScoresCanvas" for HighScoresCanvas

