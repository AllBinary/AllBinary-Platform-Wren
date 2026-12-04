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

class GeographicMapCellTypeFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GeographicMapCellTypeFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  geographicMapCellTypeArray { _geographicMapCellTypeArray }
  geographicMapCellTypeArray=(value) { _geographicMapCellTypeArray = value }

  initFields_GeographicMapCellTypeFactory() {
    _logUtil = null
    _geographicMapCellTypeArray = null
        _logUtil = LogUtil.getInstance()
        _geographicMapCellTypeArray = List.filled(512, null)
  }

  construct new() {
    super()
    initFields_GeographicMapCellTypeFactory()
  }
    

    static getInstance() {
        return GeographicMapCellTypeFactory.instance
    }
    

    get(type) {
        return _geographicMapCellTypeArray[type]
    }
    

    getGeographicMapCellTypeArray() {
        return _geographicMapCellTypeArray
    }
    

    getStartType() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getEndType() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getEmptyType() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isPath(cellType) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./GeographicMapCellType" for GeographicMapCellType

