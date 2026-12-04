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
import "../../../../../../../org/allbinary/game/configuration/feature/GameFeature" for GameFeature

class RaceTrackGameFeature is GameFeature {
    static MINI_MAP {
    if (__MINI_MAP_set == null) {
      __MINI_MAP_set = true
      __MINI_MAP = RaceTrackGameFeature.new("Mini Map")
    }
    return __MINI_MAP
  }
  static MINI_MAP=(value) {
    __MINI_MAP_set = true
    __MINI_MAP = value
  }
    static AUTO_FINISH_AI {
    if (__AUTO_FINISH_AI_set == null) {
      __AUTO_FINISH_AI_set = true
      __AUTO_FINISH_AI = RaceTrackGameFeature.new("Auto Finish AI")
    }
    return __AUTO_FINISH_AI
  }
  static AUTO_FINISH_AI=(value) {
    __AUTO_FINISH_AI_set = true
    __AUTO_FINISH_AI = value
  }

  initFields_RaceTrackGameFeature() {
  }
    

    construct new(name) {
        super(name)
    }
}


