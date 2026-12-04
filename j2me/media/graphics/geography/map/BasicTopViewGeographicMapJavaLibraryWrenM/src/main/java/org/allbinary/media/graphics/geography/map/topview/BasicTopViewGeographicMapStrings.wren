/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.graphics.geography.map.topview

import "../../../../../../../allbinary_java" for JObject, JException, JR

class BasicTopViewGeographicMapStrings is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicTopViewGeographicMapStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  DEFAULT { _DEFAULT }
  DEFAULT=(value) { _DEFAULT = value }
  OTHER { _OTHER }
  OTHER=(value) { _OTHER = value }
  WALL { _WALL }
  WALL=(value) { _WALL = value }
  OFF_MAP { _OFF_MAP }
  OFF_MAP=(value) { _OFF_MAP = value }
  FLOOR { _FLOOR }
  FLOOR=(value) { _FLOOR = value }
  DOOR { _DOOR }
  DOOR=(value) { _DOOR = value }
  STAIRS_UP { _STAIRS_UP }
  STAIRS_UP=(value) { _STAIRS_UP = value }
  STAIRS_DOWN { _STAIRS_DOWN }
  STAIRS_DOWN=(value) { _STAIRS_DOWN = value }

  initFields_BasicTopViewGeographicMapStrings() {
    _DEFAULT = null
    _OTHER = null
    _WALL = null
    _OFF_MAP = null
    _FLOOR = null
    _DOOR = null
    _STAIRS_UP = null
    _STAIRS_DOWN = null
        _DEFAULT = "Default"
        _OTHER = "Other"
        _WALL = "Wall"
        _OFF_MAP = "OffMap"
        _FLOOR = "Floor"
        _DOOR = "Door"
        _STAIRS_UP = "StairsUp"
        _STAIRS_DOWN = "StairsDown"
  }

  construct new() {
    super()
    initFields_BasicTopViewGeographicMapStrings()
  }
    

    static getInstance() {
        return BasicTopViewGeographicMapStrings.instance
    }
}


