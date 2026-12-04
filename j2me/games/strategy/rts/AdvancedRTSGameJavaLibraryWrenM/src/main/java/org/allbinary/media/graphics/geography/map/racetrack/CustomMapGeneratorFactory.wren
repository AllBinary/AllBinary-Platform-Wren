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
import "./CustomMapGeneratorBaseFactory" for CustomMapGeneratorBaseFactory

class CustomMapGeneratorFactory is CustomMapGeneratorBaseFactory {

  initFields_CustomMapGeneratorFactory() {
  }

  construct new() {
    super()
    initFields_CustomMapGeneratorFactory()
  }
    

    create(raceTrackGeographicMap) {
        return CustomMapGenerator.new(raceTrackGeographicMap)
    }
}

import "./CustomMapGenerator" for CustomMapGenerator
import "./CustomMapGeneratorBase" for CustomMapGeneratorBase
import "./RaceTrackGeographicMap" for RaceTrackGeographicMap

