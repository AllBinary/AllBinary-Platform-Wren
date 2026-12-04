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
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap

class BaseRaceTrackGeographicMap is BasicGeographicMap {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  raceTrackInfo { _raceTrackInfo }
  raceTrackInfo=(value) { _raceTrackInfo = value }
  raceTrackData { _raceTrackData }
  raceTrackData=(value) { _raceTrackData = value }
  miniGeographicMap { _miniGeographicMap }
  miniGeographicMap=(value) { _miniGeographicMap = value }

  initFields_BaseRaceTrackGeographicMap() {
    _logUtil = null
    _raceTrackInfo = null
    _raceTrackData = null
    _miniGeographicMap = null
        _logUtil = LogUtil.getInstance()
        
        
        
  }
    

    construct new(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        super(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFields_BaseRaceTrackGeographicMap()
        _raceTrackInfo = raceTrackInfo
        _raceTrackData = raceTrackData
        _miniGeographicMap = miniGeographicMap
        var miniTiledLayer = _miniGeographicMap.getAllBinaryTiledLayer()
        if ((miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns())) {
            var error = StringMaker.new().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(JR.i32(miniTiledLayer.getColumns())).append(" != ").appendint(JR.i32(this.getGeographicMapCellPositionFactory().getColumns())).toString()
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            Fiber.abort(JR.exception("Exception", error))
        }
        if ((miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows())) {
            var error = "RaceTrackMap has incorrect Mini Map rows"
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            Fiber.abort(JR.exception("Exception", error))
        }
    }
    

    getRaceTrackInfo() {
        return _raceTrackInfo
    }
    

    setRaceTrackInfo(aRaceTrackInfo) {
        _raceTrackInfo = aRaceTrackInfo
    }
    

    setMiniBasicGeographicMap(miniBasicGeographicMap) {
        _miniGeographicMap = miniBasicGeographicMap
    }
    

    getMiniBasicGeographicMap() {
        return _miniGeographicMap
    }
    

    getRaceTrackData() {
        return _raceTrackData
    }
    

    setRaceTrackData(raceTrackData) {
        _raceTrackData = raceTrackData
    }
    

    getId() {
        return super.getId()
    }
    

    getName() {
        return super.getName()
    }
    

    reset() {
        super.reset()
    }
    

    getAllBinaryTiledLayer() {
        return super.getAllBinaryTiledLayer()
    }
    

    getCellTypeFromMapCellTypeInt(cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId)
    }
    

    getCellTypeAt(cellPosition) {
        return super.getCellTypeAt(cellPosition)
    }
    

    getForegroundBasicColor() {
        return super.getForegroundBasicColor()
    }
    

    getBackgroundBasicColor() {
        return super.getBackgroundBasicColor()
    }
}

import "../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" for GeographicMapCellPositionBaseFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../java/lang/Integer" for Integer
import "./RaceTrackGeographicMapInterface" for RaceTrackGeographicMapInterface
import "./RaceTrackInfo" for RaceTrackInfo
import "./RaceTrackData" for RaceTrackData

