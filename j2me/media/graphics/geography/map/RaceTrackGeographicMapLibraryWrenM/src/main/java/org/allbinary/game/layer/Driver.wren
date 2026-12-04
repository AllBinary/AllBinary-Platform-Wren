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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class Driver is JObject {
    static NULL_DRIVER {
    if (__NULL_DRIVER_set == null) {
      __NULL_DRIVER_set = true
      __NULL_DRIVER = Driver.new(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), Aggression.new(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)))
    }
    return __NULL_DRIVER
  }
  static NULL_DRIVER=(value) {
    __NULL_DRIVER_set = true
    __NULL_DRIVER = value
  }
  turnSpeed { _turnSpeed }
  turnSpeed=(value) { _turnSpeed = value }
  trackPathSelectionSkill { _trackPathSelectionSkill }
  trackPathSelectionSkill=(value) { _trackPathSelectionSkill = value }
  aggression { _aggression }
  aggression=(value) { _aggression = value }

  initFields_Driver() {
    _turnSpeed = null
    _trackPathSelectionSkill = null
    _aggression = null
        _turnSpeed = SmallIntegerSingletonFactory.getInstance().getAt(0)
        _trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance().getAt(0)
        
  }
    

    construct new(turnSpeed, trackPathSelectionSkill, aggression) {
    super()
    initFields_Driver()
        this.setTurnSpeed(turnSpeed)
        this.setTrackPathSelectionSkill(trackPathSelectionSkill)
        _aggression = aggression
    }
    

    getTurnSpeed() {
        return _turnSpeed
    }
    

    setTurnSpeed(turnSpeed) {
        _turnSpeed = turnSpeed
    }
    

    getTrackPathSelectionSkill() {
        return _trackPathSelectionSkill
    }
    

    setTrackPathSelectionSkill(trackPathSelectionSkill) {
        _trackPathSelectionSkill = trackPathSelectionSkill
    }
    

    getAggression() {
        return _aggression
    }
    

    setAggression(aggression) {
        _aggression = aggression
    }
}

import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../java/lang/Integer" for Integer
import "./Aggression" for Aggression

