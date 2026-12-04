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

class BuildingPropertiesFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BuildingPropertiesFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  damageFloatersPaintableInterface { _damageFloatersPaintableInterface }
  damageFloatersPaintableInterface=(value) { _damageFloatersPaintableInterface = value }

  initFields_BuildingPropertiesFactory() {
    _damageFloatersPaintableInterface = null
        _damageFloatersPaintableInterface = NullPaintable.getInstance()
  }

  construct new() {
    super()
    initFields_BuildingPropertiesFactory()
  }
    

    static getInstance() {
        return BuildingPropertiesFactory.instance
    }
    

    getEfficiencyPerLevel(buildingLayer) {
        return ((10000 / buildingLayer.getMaxLevel()) + (10000 % buildingLayer.getMaxLevel()))
    }
    

    getDamageFloaters(buildingLayer) {
        var damageFloaters = DamageFloaters.getInstance()
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            damageFloaters = PtsDamageFloaters.new(buildingLayer)
            _damageFloatersPaintableInterface = damageFloaters
        } else {
            damageFloaters = DamageFloaters.new()
        }
        return damageFloaters
    }
    

    getHealthBar(buildingLayer) {
        var healthBar = NullPaintable.getInstance()
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            healthBar = HealthBar.new(buildingLayer, buildingLayer.getHealthInterface(), HealthBarTwodAnimation.new(buildingLayer, BasicHudFactory.getInstance().BOTTOMLEFT), -1)
        }
        return healthBar
    }
    

    getHashtable() {
        return StdUtil.getInstance().createHashtable()
    }
    

    getTrackingEvent(buildingLayer) {
        return TrackingEvent.new(buildingLayer)
    }
}

import "../../../../../org/allbinary/game/combat/damage/DamageFloaters" for DamageFloaters
import "../../../../../org/allbinary/game/combat/damage/PtsDamageFloaters" for PtsDamageFloaters
import "../../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" for BasicHudFactory
import "../../../../../org/allbinary/game/health/HealthBar" for HealthBar
import "../../../../../org/allbinary/game/health/HealthBarTwodAnimation" for HealthBarTwodAnimation
import "../../../../../org/allbinary/game/tracking/TrackingEvent" for TrackingEvent
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "./BuildingLayer" for BuildingLayer

