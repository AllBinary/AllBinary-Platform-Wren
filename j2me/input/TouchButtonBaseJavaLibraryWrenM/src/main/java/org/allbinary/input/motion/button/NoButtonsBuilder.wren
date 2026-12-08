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
// package org.allbinary.input.motion.button

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BaseTouchInput" for BaseTouchInput

class NoButtonsBuilder is BaseTouchInput {
  javaClassName { "org.allbinary.input.motion.button.NoButtonsBuilder" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_NoButtonsBuilder() {
    _logUtil = null
  }
  initFields_NoButtonsBuilder() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_NoButtonsBuilder()
    super()
    initFields_NoButtonsBuilder()
  }
    

    getList() {
        var jerror0 = Fiber.new {
            _logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var list = BasicArrayListUtil.getInstance().getImmutableInstance()
            return JR.methodReturn(list)
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
}

import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil

