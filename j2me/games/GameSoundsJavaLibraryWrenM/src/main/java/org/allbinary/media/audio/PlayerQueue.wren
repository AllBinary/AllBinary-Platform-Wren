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

class PlayerQueue is JObject {
  javaClassName { "org.allbinary.media.audio.PlayerQueue" }

    static TOTAL { "Sounds In Queue: " }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  list { _list }
  list=(value) { _list = value }
  max { _max }
  max=(value) { _max = value }

  initZeroes_PlayerQueue() {
    _commonStrings = null
    _list = null
    _max = 0
  }
  initFields_PlayerQueue() {
        _commonStrings = CommonStrings.getInstance()
        _list = BasicArrayListD.new()
        
  }
    
    construct new(max) {
    initZeroes_PlayerQueue()
        super()
        initFields_PlayerQueue()
        _max = max
    }
    

    add(sound) {
        var jerror0 = Fiber.new {
            if (!_list.contains(sound)) {
                _list.add(sound)
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            PreLogUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.ADD)
        }
    }
    

    process() {
        var sound = NoSound.getInstance()
        var jerror1 = Fiber.new {
            var played = false
            if ((_list.size() > 0)) {
                sound = _list.removeAt(0)
                if ((sound != null)) {
                    sound.getPlayerP().start()
                }
                while ((_list.size() > _max)) {
                    _list.removeAt(0)
                }
                played = true
            }
            return JR.methodReturn(played)
        }.try()
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            var resource = StringUtil.getInstance().EMPTY_STRING
            if ((sound != null)) {
                resource = sound.getResource()
            }
            PreLogUtil.put(JR.objectString(StringMaker.new().append(_commonStrings.EXCEPTION_LABEL).append(resource)), this, _commonStrings.PROCESS)
            return false
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
    

    clear() {
        _list.clear()
    }
    

    toString() {
        return JR.objectString(StringMaker.new().append(PlayerQueue.TOTAL).appendint(_list.size()))
    }
}

import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./NoSound" for NoSound

