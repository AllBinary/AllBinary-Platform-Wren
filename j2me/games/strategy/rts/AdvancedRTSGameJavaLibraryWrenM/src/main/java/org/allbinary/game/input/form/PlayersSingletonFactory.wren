/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class PlayersSingletonFactory is JObject {
    static total {
    if (__total_set == null) {
      __total_set = true
      __total = 0
    }
    return __total
  }
  static total=(value) {
    __total_set = true
    __total = value
  }

  initFields_PlayersSingletonFactory() {
  }

  construct new() {
    super()
    initFields_PlayersSingletonFactory()
  }
}


