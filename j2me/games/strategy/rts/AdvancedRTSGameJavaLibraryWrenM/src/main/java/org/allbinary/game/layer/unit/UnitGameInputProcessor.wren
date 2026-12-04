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
// package org.allbinary.game.layer.unit

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/input/GameInputProcessor" for GameInputProcessor

class UnitGameInputProcessor is GameInputProcessor {
  unitLayer { _unitLayer }
  unitLayer=(value) { _unitLayer = value }

  initFields_UnitGameInputProcessor() {
    _unitLayer = null
        
  }
    

    construct new(unitLayer) {
    super()
    initFields_UnitGameInputProcessor()
        _unitLayer = unitLayer
    }
}

import "./UnitLayer" for UnitLayer

