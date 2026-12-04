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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR
import "./GameInputProcessor" for GameInputProcessor

class ScrollMapGameInputProcessor is GameInputProcessor {
  scrollMapPlayerGameInput { _scrollMapPlayerGameInput }
  scrollMapPlayerGameInput=(value) { _scrollMapPlayerGameInput = value }

  initFields_ScrollMapGameInputProcessor() {
    _scrollMapPlayerGameInput = null
        
  }
    

    construct new(scrollMapPlayerGameInput) {
    super()
    initFields_ScrollMapGameInputProcessor()
        _scrollMapPlayerGameInput = scrollMapPlayerGameInput
    }
}

import "./ScrollMapPlayerGameInput" for ScrollMapPlayerGameInput

