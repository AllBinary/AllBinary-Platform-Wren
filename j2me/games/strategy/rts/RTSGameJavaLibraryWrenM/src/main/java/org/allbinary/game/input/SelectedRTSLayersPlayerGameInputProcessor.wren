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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR
import "./GameInputProcessor" for GameInputProcessor

class SelectedRTSLayersPlayerGameInputProcessor is GameInputProcessor {
  selectedRTSLayersPlayerGameInput { _selectedRTSLayersPlayerGameInput }
  selectedRTSLayersPlayerGameInput=(value) { _selectedRTSLayersPlayerGameInput = value }

  initFields_SelectedRTSLayersPlayerGameInputProcessor() {
    _selectedRTSLayersPlayerGameInput = null
        
  }
    

    construct new(selectedRTSLayersPlayerGameInput) {
    super()
    initFields_SelectedRTSLayersPlayerGameInputProcessor()
        _selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput
    }
}

import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput

