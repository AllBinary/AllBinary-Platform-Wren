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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GeographicMapCellPositionBaseFactory is JObject {

  initFields_GeographicMapCellPositionBaseFactory() {
  }

  construct new() {
    super()
    initFields_GeographicMapCellPositionBaseFactory()
  }
    

    getInstance(geographicMapInterface) {
        return BasicGeographicMapCellPositionFactory.new(geographicMapInterface)
    }
}

import "./BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "./BasicGeographicMap" for BasicGeographicMap

