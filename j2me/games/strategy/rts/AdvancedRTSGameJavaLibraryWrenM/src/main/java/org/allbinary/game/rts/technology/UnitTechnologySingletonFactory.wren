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

class UnitTechnologySingletonFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = UnitTechnologySingletonFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  damage { _damage }
  damage=(value) { _damage = value }
  health { _health }
  health=(value) { _health = value }
  reload { _reload }
  reload=(value) { _reload = value }
  repair { _repair }
  repair=(value) { _repair = value }
  speed { _speed }
  speed=(value) { _speed = value }

  initFields_UnitTechnologySingletonFactory() {
    _damage = 0
    _health = 0
    _reload = 0
    _repair = 0
    _speed = 0
        _damage = 0
        _health = 0
        _reload = 0
        _repair = 0
        _speed = 0
  }
    

    static getInstance() {
        return UnitTechnologySingletonFactory.instance
    }
    

    construct new() {
    super()
    initFields_UnitTechnologySingletonFactory()
    }
    

    init() {
        this.setDamage(0)
        this.setHealth(0)
        this.setReload(0)
        this.setRepair(0)
        this.setSpeed(0)
    }
    

    getDamage() {
        return _damage
    }
    

    setDamage(damage) {
        _damage = damage
    }
    

    getHealth() {
        return _health
    }
    

    setHealth(health) {
        _health = health
    }
    

    getReload() {
        return _reload
    }
    

    setReload(reload) {
        _reload = reload
    }
    

    getRepair() {
        return _repair
    }
    

    setRepair(repair) {
        _repair = repair
    }
    

    getSpeed() {
        return _speed
    }
    

    setSpeed(speed) {
        _speed = speed
    }
}


