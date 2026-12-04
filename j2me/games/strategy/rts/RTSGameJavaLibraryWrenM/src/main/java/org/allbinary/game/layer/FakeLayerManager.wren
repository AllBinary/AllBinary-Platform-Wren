/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager

class FakeLayerManager is AllBinaryGameLayerManager {
  geographicMapInterfaceArray { _geographicMapInterfaceArray }
  geographicMapInterfaceArray=(value) { _geographicMapInterfaceArray = value }
  cachedGeographicMapCellTypes { _cachedGeographicMapCellTypes }
  cachedGeographicMapCellTypes=(value) { _cachedGeographicMapCellTypes = value }

  initFields_FakeLayerManager() {
    _geographicMapInterfaceArray = null
    _cachedGeographicMapCellTypes = null
        _geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        _cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
  }
    

    construct new(gameInfo) {
        super(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, gameInfo)
        initFields_FakeLayerManager()
    }
    

    getGeographicMapInterface() {
        return _geographicMapInterfaceArray
    }
    

    setGeographicMapInterface(geographicMapInterfaceArray) {
        _geographicMapInterfaceArray = geographicMapInterfaceArray
        _cachedGeographicMapCellTypes = List.filled(_geographicMapInterfaceArray.count, null)
    }
    

    geographicMapCellTypeArray() {
        return _cachedGeographicMapCellTypes
    }
}

import "../../../../org/allbinary/game/GameInfo" for GameInfo
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface

