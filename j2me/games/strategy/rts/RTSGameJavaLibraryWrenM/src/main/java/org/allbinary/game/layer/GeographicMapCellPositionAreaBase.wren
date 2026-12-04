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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class GeographicMapCellPositionAreaBase is JObject {
    static NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE {
    if (__NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_set == null) {
      __NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_set = true
      __NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = GeographicMapCellPositionAreaBase.new()
    }
    return __NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE
  }
  static NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE=(value) {
    __NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_set = true
    __NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = value
  }

  initFields_GeographicMapCellPositionAreaBase() {
  }

  construct new() {
    super()
    initFields_GeographicMapCellPositionAreaBase()
  }
    

    getNextSurroundingGeographicMapCellPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getOccupyingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getSurroundingGeographicMapCellPositionList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    update(geographicMapInterface) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./GeographicMapCellPositionAreaInterface" for GeographicMapCellPositionAreaInterface

