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

class RaceTrackRoadsGeographicMapCellHistoryFactory is JObject {
    static geographicMapCellHistory {
    if (__geographicMapCellHistory_set == null) {
      __geographicMapCellHistory_set = true
      __geographicMapCellHistory = GeographicMapCellHistory.new()
    }
    return __geographicMapCellHistory
  }
  static geographicMapCellHistory=(value) {
    __geographicMapCellHistory_set = true
    __geographicMapCellHistory = value
  }

  initFields_RaceTrackRoadsGeographicMapCellHistoryFactory() {
  }
    

    construct new() {
    super()
    initFields_RaceTrackRoadsGeographicMapCellHistoryFactory()
    }
    

    static getInstance() {
        return RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory
    }
}

import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory

