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
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital

import "../../../../../allbinary_java" for JObject, JException, JR
import "./Capital" for Capital

class HudCapital is Capital {
  capitalGraphic { _capitalGraphic }
  capitalGraphic=(value) { _capitalGraphic = value }

  initFields_HudCapital() {
    _capitalGraphic = null
        
  }
    

    construct new(moneyGraphic) {
    super()
    initFields_HudCapital()
        _capitalGraphic = moneyGraphic
    }
    

    removeMoney(points) {
        super.removeMoney(points)
        _capitalGraphic.reduce(points)
    }
    

    getTotalMoney() {
        return _capitalGraphic.get()
    }
    

    addMoney(points) {
        super.addMoney(points)
        _capitalGraphic.add(points)
    }
}

import "../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud" for NumberStringHud

