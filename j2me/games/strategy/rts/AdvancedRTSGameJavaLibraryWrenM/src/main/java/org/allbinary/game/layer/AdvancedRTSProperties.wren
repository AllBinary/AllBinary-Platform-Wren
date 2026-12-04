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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class AdvancedRTSProperties is JObject {
  shakeListener { _shakeListener }
  shakeListener=(value) { _shakeListener = value }
  vibration { _vibration }
  vibration=(value) { _vibration = value }
  duration { _duration }
  duration=(value) { _duration = value }
  waypointBehaviorBase { _waypointBehaviorBase }
  waypointBehaviorBase=(value) { _waypointBehaviorBase = value }

  initFields_AdvancedRTSProperties() {
    _shakeListener = null
    _vibration = null
    _duration = 0
    _waypointBehaviorBase = null
        
        
        
        
  }
    

    static createPropertiesSimulated() {
        return AdvancedRTSProperties.new(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.NO_VIBRATION, 0, WaypointBehaviorBase.new())
    }
    

    static createProperties() {
        return AdvancedRTSProperties.new(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), (GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() * 100), WaypointBehaviorBase.new())
    }
    

    construct new(shakeListener, vibration, duration, waypointBehaviorBase) {
    super()
    initFields_AdvancedRTSProperties()
        _shakeListener = shakeListener
        _vibration = vibration
        _duration = duration
        _waypointBehaviorBase = waypointBehaviorBase
    }
}

import "../../../../org/allbinary/animation/transition/shake/NoShakeAnimationListener" for NoShakeAnimationListener
import "../../../../org/allbinary/animation/transition/shake/ShakeAnimationListener" for ShakeAnimationListener
import "../../../../org/allbinary/animation/transition/shake/ShakeAnimationListenerFactory" for ShakeAnimationListenerFactory
import "../../../../org/allbinary/game/configuration/GameConfigurationCentral" for GameConfigurationCentral
import "../../../../org/allbinary/game/tick/TickableInterface" for TickableInterface
import "../../../../org/allbinary/media/AllBinaryNoVibration" for AllBinaryNoVibration
import "../../../../org/allbinary/media/AllBinaryVibration" for AllBinaryVibration
import "../../../../org/allbinary/media/AllBinaryVibrationME" for AllBinaryVibrationME
import "./WaypointBehaviorBase" for WaypointBehaviorBase

