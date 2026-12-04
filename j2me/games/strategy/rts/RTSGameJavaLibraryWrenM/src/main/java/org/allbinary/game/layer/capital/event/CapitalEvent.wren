/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject

class CapitalEvent is AllBinaryEventObject {
  value { _value }
  value=(value) { _value = value }

  initFields_CapitalEvent() {
    _value = 0
        _value = 0
  }
    

    construct new(anyType) {
        super(anyType)
        initFields_CapitalEvent()
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("CapitalEvent: Value: \n")
        stringBuffer.appendint(this.getValue())
        return stringBuffer.toString()
    }
    

    getValue() {
        return _value
    }
    

    setValue(value) {
        _value = value
    }
}

import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker

