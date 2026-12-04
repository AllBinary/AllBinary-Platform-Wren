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

class FinalPositionRaceTrackFactory is JObject {
    static FIRST_POSITION { 1 }
    static index {
    if (__index_set == null) {
      __index_set = true
      __index = FinalPositionRaceTrackFactory.FIRST_POSITION
    }
    return __index
  }
  static index=(value) {
    __index_set = true
    __index = value
  }

  initFields_FinalPositionRaceTrackFactory() {
  }
    

    construct new() {
    super()
    initFields_FinalPositionRaceTrackFactory()
    }
    

    static getInstance() {
        return Fn.new {
var jold = FinalPositionRaceTrackFactory.index
FinalPositionRaceTrackFactory.index = JR.i32(jold + 1)
return jold
}.call()
    }
    

    static reset() {
        FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION
    }
}


