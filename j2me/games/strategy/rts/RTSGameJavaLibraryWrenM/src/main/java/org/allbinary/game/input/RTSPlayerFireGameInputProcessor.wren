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
import "./RTSPlayerGameInputProcessor" for RTSPlayerGameInputProcessor

class RTSPlayerFireGameInputProcessor is RTSPlayerGameInputProcessor {

  initFields_RTSPlayerFireGameInputProcessor() {
  }
    

    construct new(rtsPlayerGameInput) {
        super(rtsPlayerGameInput)
    }
    

    processEvent(allbinaryLayerManager, gameKeyEvent) {
        this.rtsPlayerGameInput.addForRemoval(gameKeyEvent)
    }
}

import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "./RTSPlayerGameInput" for RTSPlayerGameInput

