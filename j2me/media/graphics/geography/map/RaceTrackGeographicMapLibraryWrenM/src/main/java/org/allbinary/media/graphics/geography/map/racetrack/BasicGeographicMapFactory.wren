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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class BasicGeographicMapFactory is JObject {

  initFields_BasicGeographicMapFactory() {
  }

  construct new() {
    super()
    initFields_BasicGeographicMapFactory()
  }
    

    getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory) {
        return BasicGeographicMap.new(SmallIntegerSingletonFactory.getInstance().getAt(((raceTrackInfo.getId().intValue() + 100) + 1)), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayerFactoryInterface.getMiniInstance(raceTrackData), BasicColorFactory.getInstance().CLEAR_COLOR, BasicColorFactory.getInstance().CLEAR_COLOR, geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory.new(), geographicMapCellTypeFactory)
    }
}

import "../../../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" for GeographicMapCellPositionBaseFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "./RaceTrackInfo" for RaceTrackInfo
import "./RaceTrackData" for RaceTrackData
import "./AllBinaryTiledLayerFactoryInterface" for AllBinaryTiledLayerFactoryInterface

