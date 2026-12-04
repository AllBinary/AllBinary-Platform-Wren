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
import "./BaseRaceTrackGeographicMap" for BaseRaceTrackGeographicMap

class RaceTrackGeographicMap is BaseRaceTrackGeographicMap {
  customMapGenerator { _customMapGenerator }
  customMapGenerator=(value) { _customMapGenerator = value }

  initFields_RaceTrackGeographicMap() {
    _customMapGenerator = null
        
  }
    

    construct new(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory) {
        super(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance(raceTrackInfo, raceTrackData), BasicGeographicMapFactory.new().getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFields_RaceTrackGeographicMap()
        _customMapGenerator = customMapGeneratorBaseFactory.create(this)
    }
    

    getCustomMapGenerator() {
        return _customMapGenerator
    }
    

    isValid(geographicMapCellPosition) {
        var customMapArray = _customMapGenerator.getCustomMapArray()
        if ((geographicMapCellPosition.getColumn() >= customMapArray[0].count)) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append("Column: ")
            stringBuffer.appendint(JR.i32(geographicMapCellPosition.getColumn()))
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray[0].count)
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            if ((geographicMapCellPosition.getColumn() == customMapArray[0].count)) {
                return true
            } else {
                return false
            }
        } else if ((geographicMapCellPosition.getRow() > customMapArray.count)) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append("Row: ")
            stringBuffer.appendint(JR.i32(geographicMapCellPosition.getRow()))
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray.count)
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            if ((geographicMapCellPosition.getRow() == customMapArray.count)) {
                return true
            } else {
                return false
            }
        }
        return true
    }
}

import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" for GeographicMapCellPositionBaseFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "./CustomMapGeneratorBase" for CustomMapGeneratorBase
import "./BasicGeographicMapFactory" for BasicGeographicMapFactory
import "./RaceTrackInfo" for RaceTrackInfo
import "./RaceTrackData" for RaceTrackData
import "./AllBinaryTiledLayerFactoryInterface" for AllBinaryTiledLayerFactoryInterface
import "./CustomMapGeneratorBaseFactory" for CustomMapGeneratorBaseFactory

