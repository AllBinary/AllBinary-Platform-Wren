/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR

class NullRTSFormInputFactory is JObject {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = RTSFormInput.new(BasicGroupFactory.getInstance().NONE_ARRAY)
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initFields_NullRTSFormInputFactory() {
  }

  construct new() {
    super()
    initFields_NullRTSFormInputFactory()
  }
    

    static getInstance() {
        return NullRTSFormInputFactory.SINGLETON
    }
}

import "../../../../../org/allbinary/game/identification/BasicGroupFactory" for BasicGroupFactory
import "./RTSFormInput" for RTSFormInput

