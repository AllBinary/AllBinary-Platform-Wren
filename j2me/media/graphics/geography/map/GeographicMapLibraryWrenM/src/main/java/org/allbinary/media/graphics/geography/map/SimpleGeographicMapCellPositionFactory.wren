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

import "../../../../../../allbinary_java" for JObject, JException, JR

class SimpleGeographicMapCellPositionFactory is JObject {
    static NULL_GEOGRAPHIC_MAP_CELL_POSITION {
    if (__NULL_GEOGRAPHIC_MAP_CELL_POSITION_set == null) {
      __NULL_GEOGRAPHIC_MAP_CELL_POSITION_set = true
      __NULL_GEOGRAPHIC_MAP_CELL_POSITION = GeographicMapCellPosition.new(-1, -1, -1, -1, -1, -1)
    }
    return __NULL_GEOGRAPHIC_MAP_CELL_POSITION
  }
  static NULL_GEOGRAPHIC_MAP_CELL_POSITION=(value) {
    __NULL_GEOGRAPHIC_MAP_CELL_POSITION_set = true
    __NULL_GEOGRAPHIC_MAP_CELL_POSITION = value
  }

  initFields_SimpleGeographicMapCellPositionFactory() {
  }

  construct new() {
    super()
    initFields_SimpleGeographicMapCellPositionFactory()
  }
    

    getInstance(geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        return GeographicMapCellPosition.new(i_column, i_row, columns, rows, width, height)
    }
}

import "./GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./BasicGeographicMap" for BasicGeographicMap

