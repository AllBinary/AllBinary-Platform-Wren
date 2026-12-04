/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class CustomMapGeneratorBaseFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = CustomMapGeneratorBaseFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_CustomMapGeneratorBaseFactory() {
  }
    

    static getInstance() {
        return CustomMapGeneratorBaseFactory.instance
    }
    

    construct new() {
    super()
    initFields_CustomMapGeneratorBaseFactory()
    }
    

    create(raceTrackGeographicMap) {
        return CustomMapGeneratorBase.new()
    }
}

import "./CustomMapGeneratorBase" for CustomMapGeneratorBase
import "./RaceTrackGeographicMap" for RaceTrackGeographicMap

