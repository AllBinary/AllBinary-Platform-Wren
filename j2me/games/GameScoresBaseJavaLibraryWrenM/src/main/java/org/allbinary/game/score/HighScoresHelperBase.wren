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
// package org.allbinary.game.score

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class HighScoresHelperBase is JObject {
  javaClassName { "org.allbinary.game.score.HighScoresHelperBase" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  highScoresArrayP { _highScoresArrayP }
  highScoresArrayP=(value) { _highScoresArrayP = value }

  initZeroes_HighScoresHelperBase() {
    _logUtil = null
    _highScoresArrayP = null
  }
  initFields_HighScoresHelperBase() {
        _logUtil = LogUtil.getInstance()
        _highScoresArrayP = LastFetchHighScoresFactory.getInstance().highScoresArray
  }

  construct new() {
    initZeroes_HighScoresHelperBase()
    super()
    initFields_HighScoresHelperBase()
  }
    

    setHighScoresArray(highScoresArrayP) {
        if ((highScoresArrayP != null)) {
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(JR.objectString(StringMaker.new().append(commonStrings.START).appendint(highScoresArrayP.count)), this, "setHighScoresArray")
        } else {
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(commonStrings.START, this, "setHighScoresArray")
        }
        _highScoresArrayP = highScoresArrayP
    }
    

    getNextHighScores() {
        return NullHighScoresSingletonFactory.getInstance()
    }
    

    isAnyHighScores() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setSelectedHighScores(selectedHighScores) {
    }
    

    getSelectedHighScores() {
        return NullHighScoresSingletonFactory.getInstance()
    }
    

    getHighScoresArray() {
        return _highScoresArrayP
    }
    

    selectHighScores() {
    }
}

import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./LastFetchHighScoresFactory" for LastFetchHighScoresFactory
import "./NullHighScoresSingletonFactory" for NullHighScoresSingletonFactory

