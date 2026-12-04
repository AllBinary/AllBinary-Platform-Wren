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
// package org.allbinary.game.layer.hud

import "../../../../../allbinary_java" for JObject, JException, JR

class LapInfo is JObject {
    static NULL_LAP_INFO {
    if (__NULL_LAP_INFO_set == null) {
      __NULL_LAP_INFO_set = true
      __NULL_LAP_INFO = LapInfo.new(-1)
    }
    return __NULL_LAP_INFO
  }
  static NULL_LAP_INFO=(value) {
    __NULL_LAP_INFO_set = true
    __NULL_LAP_INFO = value
  }
  numberOfLaps { _numberOfLaps }
  numberOfLaps=(value) { _numberOfLaps = value }
  totalLaps { _totalLaps }
  totalLaps=(value) { _totalLaps = value }

  initFields_LapInfo() {
    _numberOfLaps = 0
    _totalLaps = 0
        
        
  }
    

    construct new(totalLaps) {
    super()
    initFields_LapInfo()
        _totalLaps = totalLaps
        _numberOfLaps = 1
    }
    

    add() {
        _numberOfLaps = JR.i32(_numberOfLaps + 1)
    }
    

    getCurrentLap() {
        return _numberOfLaps
    }
    

    getTotalLaps() {
        return _totalLaps
    }
    

    isDone() {
        if ((_numberOfLaps >= _totalLaps)) {
            return true
        }
        return false
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("isDone: ")
        stringBuffer.appendboolean(this.isDone())
        stringBuffer.append(" CurrentLap: ")
        stringBuffer.appendint(this.getCurrentLap())
        stringBuffer.append(" Total Laps: ")
        stringBuffer.appendint(this.getTotalLaps())
        return stringBuffer.toString()
    }
}

import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker

