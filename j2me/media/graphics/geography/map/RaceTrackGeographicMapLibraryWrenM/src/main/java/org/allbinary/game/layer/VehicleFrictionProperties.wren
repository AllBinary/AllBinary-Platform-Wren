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
import "../../../../org/allbinary/game/physics/FrictionProperties" for FrictionProperties

class VehicleFrictionProperties is FrictionProperties {
  TIRE_FRICTION_NOMINATOR { _TIRE_FRICTION_NOMINATOR }
  TIRE_FRICTION_NOMINATOR=(value) { _TIRE_FRICTION_NOMINATOR = value }
  BRAKE_FRICTION_NOMINATOR { _BRAKE_FRICTION_NOMINATOR }
  BRAKE_FRICTION_NOMINATOR=(value) { _BRAKE_FRICTION_NOMINATOR = value }
  AIR_FRICTION_NOMINATOR { _AIR_FRICTION_NOMINATOR }
  AIR_FRICTION_NOMINATOR=(value) { _AIR_FRICTION_NOMINATOR = value }
  CRASH_FRICTION_NOMINATOR { _CRASH_FRICTION_NOMINATOR }
  CRASH_FRICTION_NOMINATOR=(value) { _CRASH_FRICTION_NOMINATOR = value }

  initFields_VehicleFrictionProperties() {
    _TIRE_FRICTION_NOMINATOR = 0
    _BRAKE_FRICTION_NOMINATOR = 0
    _AIR_FRICTION_NOMINATOR = 0
    _CRASH_FRICTION_NOMINATOR = 0
        
        
        
        
  }
    

    construct new(tireFriction, brakeFriction, airFriction, crashFriction) {
    super()
    initFields_VehicleFrictionProperties()
        _TIRE_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - tireFriction)
        _BRAKE_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - brakeFriction)
        _AIR_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - airFriction)
        _CRASH_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - crashFriction)
    }
    

    getTireFrictionNominator() {
        return _TIRE_FRICTION_NOMINATOR
    }
    

    getBrakeFrictionNominator() {
        return _BRAKE_FRICTION_NOMINATOR
    }
    

    getAirFrictionNominator() {
        return _AIR_FRICTION_NOMINATOR
    }
    

    getCrashFrictionNominator() {
        return _CRASH_FRICTION_NOMINATOR
    }
}

import "../../../../org/allbinary/game/physics/friction/FrictionData" for FrictionData

