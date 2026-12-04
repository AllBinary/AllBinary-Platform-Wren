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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/physics/FrictionProperties" for FrictionProperties

class CharacterFrictionProperties is FrictionProperties {
  WATER_FRICTION_NOMINATOR { _WATER_FRICTION_NOMINATOR }
  WATER_FRICTION_NOMINATOR=(value) { _WATER_FRICTION_NOMINATOR = value }
  AIR_FRICTION_NOMINATOR { _AIR_FRICTION_NOMINATOR }
  AIR_FRICTION_NOMINATOR=(value) { _AIR_FRICTION_NOMINATOR = value }
  COLLISION_FRICTION_NOMINATOR { _COLLISION_FRICTION_NOMINATOR }
  COLLISION_FRICTION_NOMINATOR=(value) { _COLLISION_FRICTION_NOMINATOR = value }

  initFields_CharacterFrictionProperties() {
    _WATER_FRICTION_NOMINATOR = 0
    _AIR_FRICTION_NOMINATOR = 0
    _COLLISION_FRICTION_NOMINATOR = 0
        
        
        
  }
    

    construct new(airFriction, waterFriction, collisionFriction) {
    super()
    initFields_CharacterFrictionProperties()
        _AIR_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - airFriction)
        _COLLISION_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - collisionFriction)
        _WATER_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - waterFriction)
    }
    

    getWATER_FRICTION_NOMINATOR() {
        return _WATER_FRICTION_NOMINATOR
    }
    

    getAIR_FRICTION_NOMINATOR() {
        return _AIR_FRICTION_NOMINATOR
    }
    

    getCOLLISION_FRICTION_NOMINATOR() {
        return _COLLISION_FRICTION_NOMINATOR
    }
}

import "../../../../../org/allbinary/game/physics/friction/FrictionData" for FrictionData

