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
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory

class BasicTopViewGeographicMapCellTypeFactory is GeographicMapCellTypeFactory {
  BLOCK_CELL_TYPE { _BLOCK_CELL_TYPE }
  BLOCK_CELL_TYPE=(value) { _BLOCK_CELL_TYPE = value }
  OFF_MAP_CELL_TYPE { _OFF_MAP_CELL_TYPE }
  OFF_MAP_CELL_TYPE=(value) { _OFF_MAP_CELL_TYPE = value }
  FLOOR_CELL_TYPE { _FLOOR_CELL_TYPE }
  FLOOR_CELL_TYPE=(value) { _FLOOR_CELL_TYPE = value }
  DOOR_CELL_TYPE { _DOOR_CELL_TYPE }
  DOOR_CELL_TYPE=(value) { _DOOR_CELL_TYPE = value }
  STAIRS_UP_CELL_TYPE { _STAIRS_UP_CELL_TYPE }
  STAIRS_UP_CELL_TYPE=(value) { _STAIRS_UP_CELL_TYPE = value }
  STAIRS_DOWN_CELL_TYPE { _STAIRS_DOWN_CELL_TYPE }
  STAIRS_DOWN_CELL_TYPE=(value) { _STAIRS_DOWN_CELL_TYPE = value }
  OTHER_CELL_TYPE { _OTHER_CELL_TYPE }
  OTHER_CELL_TYPE=(value) { _OTHER_CELL_TYPE = value }
  maxTileId { _maxTileId }
  maxTileId=(value) { _maxTileId = value }

  initFields_BasicTopViewGeographicMapCellTypeFactory() {
    _BLOCK_CELL_TYPE = null
    _OFF_MAP_CELL_TYPE = null
    _FLOOR_CELL_TYPE = null
    _DOOR_CELL_TYPE = null
    _STAIRS_UP_CELL_TYPE = null
    _STAIRS_DOWN_CELL_TYPE = null
    _OTHER_CELL_TYPE = null
    _maxTileId = 0
        
        
        
        
        
        
        
        
  }
    

    construct new(tileTypeToTileIdsMap, maxTileId) {
    super()
    initFields_BasicTopViewGeographicMapCellTypeFactory()
        var commonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        _maxTileId = maxTileId
        var basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance()
        var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
        var geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray()
        var type = 0
        if ((geographicMapCellTypeArray[type] == null)) {
            RaceTrackGeographicMapCellType.new(CommonStrings.getInstance().UNKNOWN, type, 999, 0)
        } else {
        }
        var BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1)
        var OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE
        var FLOOR_CELL_TYPE = BLOCK_CELL_TYPE
        var DOOR_CELL_TYPE = BLOCK_CELL_TYPE
        var STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE
        var STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE
        var OTHER_CELL_TYPE = BLOCK_CELL_TYPE
        var keyArray = HashtableUtil.getInstance().getKeysAsArray(tileTypeToTileIdsMap)
        var size = keyArray.count
        var idsWithTypeList = null
        var key = null
        var basicPlatormGeographicMapCellType = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            key = keyArray[index]
            idsWithTypeList = tileTypeToTileIdsMap.get(key)
            if ((key == basicTopViewGeographicMapStrings.WALL)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000)
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.OFF_MAP)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001)
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.FLOOR)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1)
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.DOOR)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1)
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_UP)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1)
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1)
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
            } else if ((key == basicTopViewGeographicMapStrings.OTHER)) {
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1)
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
            }
            }
        }
        _BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        _OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
        _FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
        _DOOR_CELL_TYPE = DOOR_CELL_TYPE
        _STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
        _STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
        _OTHER_CELL_TYPE = OTHER_CELL_TYPE
        type = JR.i32(_maxTileId - 1)
        if ((geographicMapCellTypeArray[type] == null)) {
            RaceTrackGeographicMapCellType.new(commonStrings.START, type, 1, 0)
        } else {
        }
        type = JR.i32(_maxTileId - 2)
        if ((geographicMapCellTypeArray[type] == null)) {
            RaceTrackGeographicMapCellType.new(commonStrings.START, type, 1, 0)
        } else {
        }
    }
    

    getStartType() {
        return JR.i32(_maxTileId - 1)
    }
    

    getEndType() {
        return JR.i32(_maxTileId - 2)
    }
    

    getEmptyType() {
        return _FLOOR_CELL_TYPE.getTypes()[0]
    }
    

    isPath(cellType) {
        if (_FLOOR_CELL_TYPE.isType(cellType)) {
            return true
        }
        return false
    }
    

    toString() {
        return StringMaker.new().append("key: WALL/BLOCK_CELL_TYPE: ").append(_BLOCK_CELL_TYPE.toString()).append("key: FLOOR_CELL_TYPE: ").append(_FLOOR_CELL_TYPE.toString()).append("key: OTHER_CELL_TYPE: ").append(_OTHER_CELL_TYPE.toString()).append("key: OFF_MAP_CELL_TYPE: ").append(_OFF_MAP_CELL_TYPE.toString()).append("key: DOOR_CELL_TYPE: ").append(_DOOR_CELL_TYPE.toString()).append("key: STAIRS_DOWN_CELL_TYPE: ").append(_STAIRS_DOWN_CELL_TYPE.toString()).append("key: STAIRS_UP_CELL_TYPE: ").append(_STAIRS_UP_CELL_TYPE.toString()).toString()
    }
}

import "../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "../../../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/HashtableUtil" for HashtableUtil
import "./BasicTopViewGeographicMapCellType" for BasicTopViewGeographicMapCellType
import "./BasicTopViewGeographicMapStrings" for BasicTopViewGeographicMapStrings

