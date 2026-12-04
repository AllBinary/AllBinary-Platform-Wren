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

class VehicleProperties is JObject {
  velocityProperties { _velocityProperties }
  velocityProperties=(value) { _velocityProperties = value }
  vehicleFrictionProperties { _vehicleFrictionProperties }
  vehicleFrictionProperties=(value) { _vehicleFrictionProperties = value }

  initFields_VehicleProperties() {
    _velocityProperties = null
    _vehicleFrictionProperties = null
        
        
  }
    

    construct new(velocityProperties, vehicleFrictionProperties) {
    super()
    initFields_VehicleProperties()
        _velocityProperties = velocityProperties
        _vehicleFrictionProperties = vehicleFrictionProperties
    }
    

    getVehicleFrictionProperties() {
        return _vehicleFrictionProperties
    }
    

    setVehicleFrictionProperties(vehicleFrictionProperties) {
        _vehicleFrictionProperties = vehicleFrictionProperties
    }
    

    getVelocityProperties() {
        return _velocityProperties
    }
}

import "../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "./VehicleFrictionProperties" for VehicleFrictionProperties

