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

import "../../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GeographicMapCellType is JObject {
    static NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY {
    if (__NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY_set == null) {
      __NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY_set = true
      __NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = List.filled(0, null)
    }
    return __NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
  }
  static NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY=(value) {
    __NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY_set = true
    __NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = value
  }
    static NULL_GEOGRAPHIC_MAP_CELL_TYPE {
    if (__NULL_GEOGRAPHIC_MAP_CELL_TYPE_set == null) {
      __NULL_GEOGRAPHIC_MAP_CELL_TYPE_set = true
      __NULL_GEOGRAPHIC_MAP_CELL_TYPE = GeographicMapCellType.new(Integer.MIN_VALUE, 0)
    }
    return __NULL_GEOGRAPHIC_MAP_CELL_TYPE
  }
  static NULL_GEOGRAPHIC_MAP_CELL_TYPE=(value) {
    __NULL_GEOGRAPHIC_MAP_CELL_TYPE_set = true
    __NULL_GEOGRAPHIC_MAP_CELL_TYPE = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  type { _type }
  type=(value) { _type = value }

  initFields_GeographicMapCellType() {
    _logUtil = null
    _type = 0
        _logUtil = LogUtil.getInstance()
        
  }
    

    construct new(type, reset) {
    super()
    initFields_GeographicMapCellType()
        _type = type
        if ((type != Integer.MIN_VALUE)) {
            var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
            var geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray()
            if (((geographicMapCellTypeArray[type] == null) || (reset == 1))) {
                geographicMapCellTypeArray[type] = this
            } else {
                if ((reset != -1)) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
            }
        }
    }
    

    getType() {
        return _type
    }
    

    toString() {
        return SmallIntegerSingletonFactory.getInstance().getAt(_type).toString()
    }
}

import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../java/lang/Integer" for Integer
import "./GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory

