/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.building

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BuildingPropertiesFactory" for BuildingPropertiesFactory

class SimulatedBuildingPropertiesFactory is BuildingPropertiesFactory {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = SimulatedBuildingPropertiesFactory.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }

  initFields_SimulatedBuildingPropertiesFactory() {
  }

  construct new() {
    super()
    initFields_SimulatedBuildingPropertiesFactory()
  }
    

    static getInstance() {
        return SimulatedBuildingPropertiesFactory.instanceC
    }
    

    getEfficiencyPerLevel(buildingLayer) {
        return 0
    }
    

    getDamageFloaters(buildingLayer) {
        var damageFloaters = DamageFloaters.getInstance()
        this.damageFloatersPaintableInterface = damageFloaters
        return damageFloaters
    }
    

    getHealthBar(buildingLayer) {
        return NullPaintable.getInstance()
    }
    

    getHashtable() {
        return StdUtil.getInstance().NULL_TABLE
    }
    

    getTrackingEvent(buildingLayer) {
        return TrackingEvent.new(TrackingEventHandler.getInstance())
    }
}

import "../../../../../org/allbinary/game/combat/damage/DamageFloaters" for DamageFloaters
import "../../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "./BuildingLayer" for BuildingLayer

