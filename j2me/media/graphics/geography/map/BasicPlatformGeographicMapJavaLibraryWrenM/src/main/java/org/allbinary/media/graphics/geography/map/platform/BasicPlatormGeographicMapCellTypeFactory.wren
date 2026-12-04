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
// package org.allbinary.media.graphics.geography.map.platform

import "../../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory

class BasicPlatormGeographicMapCellTypeFactory is GeographicMapCellTypeFactory {
  enumerationUtil { _enumerationUtil }
  enumerationUtil=(value) { _enumerationUtil = value }
  BLOCK_CELL_TYPE { _BLOCK_CELL_TYPE }
  BLOCK_CELL_TYPE=(value) { _BLOCK_CELL_TYPE = value }
  JUMP_THRU_CELL_TYPE { _JUMP_THRU_CELL_TYPE }
  JUMP_THRU_CELL_TYPE=(value) { _JUMP_THRU_CELL_TYPE = value }
  LADDER_CELL_TYPE { _LADDER_CELL_TYPE }
  LADDER_CELL_TYPE=(value) { _LADDER_CELL_TYPE = value }
  maxTileId { _maxTileId }
  maxTileId=(value) { _maxTileId = value }

  initFields_BasicPlatormGeographicMapCellTypeFactory() {
    _enumerationUtil = null
    _BLOCK_CELL_TYPE = null
    _JUMP_THRU_CELL_TYPE = null
    _LADDER_CELL_TYPE = null
    _maxTileId = 0
        _enumerationUtil = EnumerationUtil.getInstance()
        
        
        
        
  }
    

    construct new(tileTypeToTileIdsMap, maxTileId) {
    super()
    initFields_BasicPlatormGeographicMapCellTypeFactory()
        var commonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT)
        _maxTileId = maxTileId
        GeographicMapCellType.new(0, 0)
        var BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType(1)
        var JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE
        var LADDER_CELL_TYPE = BLOCK_CELL_TYPE
        var PLATFORM = "Platform"
        var JUMP_TRHU = "JumpThru"
        var LADDER = "Ladder"
        var enumeration = tileTypeToTileIdsMap.keys()
        var idsWithTypeList = null
        var key = null
        var basicPlatormGeographicMapCellType = null
        while (_enumerationUtil.hasMoreElements(enumeration)) {
            key = _enumerationUtil.nextElement(enumeration)
            this.logUtil.putF(key, this, commonStrings.INIT)
            idsWithTypeList = tileTypeToTileIdsMap.get(key)
            basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new(idsWithTypeList)
            if ((key == PLATFORM)) {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            }
            if ((key == JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType
            }
            if ((key == LADDER)) {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType
            }
        }
        _BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        _JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
        _LADDER_CELL_TYPE = LADDER_CELL_TYPE
        GeographicMapCellType.new(JR.i32(_maxTileId - 1), 0)
        GeographicMapCellType.new(JR.i32(_maxTileId - 2), 0)
    }
    

    getStartType() {
        return JR.i32(_maxTileId - 1)
    }
    

    getEndType() {
        return JR.i32(_maxTileId - 2)
    }
    

    getEmptyType() {
        return 0
    }
    

    isPath(cellType) {
        if ((cellType.getType() == 0)) {
            return true
        }
        return false
    }
}

import "../../../../../../../java/util/Enumeration" for Enumeration
import "../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/EnumerationUtil" for EnumerationUtil
import "./BasicPlatormGeographicMapCellType" for BasicPlatormGeographicMapCellType

