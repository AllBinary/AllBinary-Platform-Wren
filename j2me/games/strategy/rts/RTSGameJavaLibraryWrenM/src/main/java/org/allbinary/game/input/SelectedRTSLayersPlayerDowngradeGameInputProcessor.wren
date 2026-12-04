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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./SelectedRTSLayersPlayerGameInputProcessor" for SelectedRTSLayersPlayerGameInputProcessor

class SelectedRTSLayersPlayerDowngradeGameInputProcessor is SelectedRTSLayersPlayerGameInputProcessor {

  initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor() {
  }
    

    construct new(selectedRTSLayersPlayerGameInput) {
        super(selectedRTSLayersPlayerGameInput)
    }
    

    processEvent(allbinaryLayerManager, gameKeyEvent) {
        this.selectedRTSLayersPlayerGameInput.downgrade()
    }
}

import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput

