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
// package org.allbinary.media.graphics.geography.map.event

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeographicMapCellPositionEventUtil is JObject {
  geographicMapCellPositionEvent { _geographicMapCellPositionEvent }
  geographicMapCellPositionEvent=(value) { _geographicMapCellPositionEvent = value }
  geographicMapCellPositionEventHandler { _geographicMapCellPositionEventHandler }
  geographicMapCellPositionEventHandler=(value) { _geographicMapCellPositionEventHandler = value }

  initFields_GeographicMapCellPositionEventUtil() {
    _geographicMapCellPositionEvent = null
    _geographicMapCellPositionEventHandler = null
        
        _geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance()
  }
    

    construct new(anyType) {
    super()
    initFields_GeographicMapCellPositionEventUtil()
        _geographicMapCellPositionEvent = GeographicMapCellPositionEvent.new(anyType, CellPositionFactory.getInstance().NONE)
    }
    

    update(geographicMapCellPositionTracking) {
        _geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition())
        _geographicMapCellPositionEventHandler.fireEvent(_geographicMapCellPositionEvent)
    }
    

    remove(geographicMapCellPositionTracking) {
        _geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition())
        _geographicMapCellPositionEventHandler.fireRemoveEvent(_geographicMapCellPositionEvent)
    }
}

import "../../../../../../../org/allbinary/graphics/CellPositionFactory" for CellPositionFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking" for GeographicMapCellPositionTracking
import "./GeographicMapCellPositionEvent" for GeographicMapCellPositionEvent
import "./GeographicMapCellPositionEventHandler" for GeographicMapCellPositionEventHandler

