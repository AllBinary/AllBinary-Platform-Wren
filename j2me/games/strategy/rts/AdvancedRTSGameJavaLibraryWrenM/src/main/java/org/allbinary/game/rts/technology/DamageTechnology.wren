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
// package org.allbinary.game.rts.technology

import "../../../../../allbinary_java" for JObject, JException, JR

class DamageTechnology is JObject {
  level { _level }
  level=(value) { _level = value }
  maxLevel { _maxLevel }
  maxLevel=(value) { _maxLevel = value }

  initFields_DamageTechnology() {
    _level = 0
    _maxLevel = 0
        _level = 0
        
  }
    

    construct new(maxLevel) {
    super()
    initFields_DamageTechnology()
        _maxLevel = maxLevel
    }
    

    isCompleted() {
        return false
    }
    

    getPercentComplete() {
        return 0
    }
    

    getLevel() {
        return _level
    }
    

    getMaxLevel() {
        return _maxLevel
    }
    

    getCost() {
        return 0
    }
    

    downgrade() {
    }
    

    getDowngradeCost() {
        return 0
    }
    

    isDowngradeable() {
        return false
    }
    

    getUpgradeCost() {
        return JR.i32((JR.i32(this.getLevel() * this.getLevel())) * 1000)
    }
    

    isUpgradeable() {
        if ((this.getLevel() < this.getMaxLevel())) {
            return true
        } else {
            return false
        }
    }
    

    upgrade() {
        _level = JR.i32(_level + 1)
        var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setDamage((unitTechnologySingletonFactory.getDamage() + (JR.i32(this.getLevel() * 100))))
    }
    

    isSelfUpgradeable() {
        return false
    }
}

import "../../../../../org/allbinary/game/layer/RTSInterface" for RTSInterface
import "./UnitTechnologySingletonFactory" for UnitTechnologySingletonFactory

