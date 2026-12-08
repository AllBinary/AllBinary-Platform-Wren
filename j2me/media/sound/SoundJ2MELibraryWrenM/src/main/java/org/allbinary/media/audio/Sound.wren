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
// package org.allbinary.media.audio

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class Sound is JObject {
  javaClassName { "org.allbinary.media.audio.Sound" }

  resource { _resource }
  resource=(value) { _resource = value }
  player { _player }
  player=(value) { _player = value }

  initZeroes_Sound() {
    _resource = null
    _player = null
  }
  initFields_Sound() {
        
        _player = NoPlayer.NO_PLAYER
  }
    
    construct new(resource) {
    initZeroes_Sound()
        super()
        initFields_Sound()
        _resource = resource
    }
    

    getResource() {
        return _resource
    }
    

    getPlayerP() {
        return _player
    }
    

    setPlayerP(player) {
        _player = player
    }
    

    init() {
    }
    

    getDuration() {
        return -1
    }
    

    run() {
        var jerror0 = Fiber.new {
            _player.start()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            PreLogUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN)
        }
    }
}

import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./NoPlayer" for NoPlayer

