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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR

class RaceTrackFrictionProperties is JObject {
  ROAD_FRICTION_NOMINATOR { _ROAD_FRICTION_NOMINATOR }
  ROAD_FRICTION_NOMINATOR=(value) { _ROAD_FRICTION_NOMINATOR = value }
  GROUND_FRICTION_NOMINATOR { _GROUND_FRICTION_NOMINATOR }
  GROUND_FRICTION_NOMINATOR=(value) { _GROUND_FRICTION_NOMINATOR = value }

  initFields_RaceTrackFrictionProperties() {
    _ROAD_FRICTION_NOMINATOR = 0
    _GROUND_FRICTION_NOMINATOR = 0
        
        
  }
    

    construct new(roadFriction, groundFriction) {
    super()
    initFields_RaceTrackFrictionProperties()
        _ROAD_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - roadFriction)
        _GROUND_FRICTION_NOMINATOR = (FrictionData.getFrictionDenominator() - groundFriction)
    }
    

    getRoadFrictionNominator() {
        return _ROAD_FRICTION_NOMINATOR
    }
    

    getGroundFrictionNominator() {
        return _GROUND_FRICTION_NOMINATOR
    }
}

import "../../../../../../../org/allbinary/game/physics/friction/FrictionData" for FrictionData

