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
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType

class RaceTrackGeographicMapCellType is GeographicMapCellType {
  name { _name }
  name=(value) { _name = value }
  travelCost { _travelCost }
  travelCost=(value) { _travelCost = value }

  initFields_RaceTrackGeographicMapCellType() {
    _name = null
    _travelCost = 0
        
        
  }
    

    construct new(name, type, travelCost, reset) {
        super(type, reset)
        initFields_RaceTrackGeographicMapCellType()
        _name = name
        _travelCost = travelCost
    }
    

    getTravelCost() {
        return _travelCost
    }
}


