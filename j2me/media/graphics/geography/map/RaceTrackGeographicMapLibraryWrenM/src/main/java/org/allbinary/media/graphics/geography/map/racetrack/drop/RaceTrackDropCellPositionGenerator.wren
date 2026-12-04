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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

import "../../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator" for BaseDropCellPositionGenerator

class RaceTrackDropCellPositionGenerator is BaseDropCellPositionGenerator {
  list { _list }
  list=(value) { _list = value }
  timeDelayHelper { _timeDelayHelper }
  timeDelayHelper=(value) { _timeDelayHelper = value }
  STRAIGHTAWAY { _STRAIGHTAWAY }
  STRAIGHTAWAY=(value) { _STRAIGHTAWAY = value }
  raceTrackGeographicMap { _raceTrackGeographicMap }
  raceTrackGeographicMap=(value) { _raceTrackGeographicMap = value }
  raceTrackGeographicMapCellTypeFactory { _raceTrackGeographicMapCellTypeFactory }
  raceTrackGeographicMapCellTypeFactory=(value) { _raceTrackGeographicMapCellTypeFactory = value }
  basicArrayListUtil { _basicArrayListUtil }
  basicArrayListUtil=(value) { _basicArrayListUtil = value }

  initFields_RaceTrackDropCellPositionGenerator() {
    _list = null
    _timeDelayHelper = null
    _STRAIGHTAWAY = 0
    _raceTrackGeographicMap = null
    _raceTrackGeographicMapCellTypeFactory = null
    _basicArrayListUtil = null
        _list = BasicArrayListD.new()
        
        _STRAIGHTAWAY = 4
        _raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP
        _raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
        _basicArrayListUtil = BasicArrayListUtil.getInstance()
  }
    

    construct new() {
    super()
    initFields_RaceTrackDropCellPositionGenerator()
        _timeDelayHelper = TimeDelayHelper.new(10000)
    }
    

    init() {
        _list.clear()
    }
    

    isDropAllowedAt(geographicMapCellPosition) {
        var raceTrackGeographicMapCellType = _raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)
        var raceTrackGeographicMapCellTypeFactory = _raceTrackGeographicMapCellTypeFactory
        if (((raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) || (raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE))) {
            return true
        }
        return false
    }
    

    update(allBinaryGameLayerManager, geographicMapInterface) {
        this.init()
        var baseRaceTrackGeographicMap = geographicMapInterface
        _raceTrackGeographicMap = baseRaceTrackGeographicMap
        _raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()
        var roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()
        var trackedList = roadGeographicMapCellHistory.getTracked()
        var geographicMapCellPosition = null
        var lastIndex = JR.i32(trackedList.size() - 1)
        var total = 0
        var ahead = 0
        if (true) {
            var index = lastIndex
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index > 0))) break
            geographicMapCellPosition = trackedList.get(index)
            total = 0
            ahead = index
            while (this.isDropAllowedAt(trackedList.get(ahead))) {
                total = JR.i32(total + 1)
                if ((total > _STRAIGHTAWAY)) {
                    _list.add(geographicMapCellPosition)
                    break
                }
                ahead = JR.i32(ahead + 1)
                if ((ahead > lastIndex)) {
                    break
                }
            }
            }
        }
        var size = _list.size()
        if (true) {
            var index = JR.i32(size - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            this.drop(allBinaryGameLayerManager, index)
            }
        }
    }
    

    processTick(allBinaryLayerManager) {
        if (_timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            var index = _basicArrayListUtil.getRandomIndex(_list)
            this.drop(allBinaryLayerManager, index)
        }
    }
    

    drop(allBinaryLayerManager, index) {
        Fiber.abort(JR.exception("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED))
    }
}

import "../../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap" for BaseRaceTrackGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/NullRaceTrackGeographicMap" for NullRaceTrackGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory" for RaceTrackGeographicMapCellTypeFactory
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface" for RaceTrackGeographicMapInterface
import "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory" for RaceTrackRoadsGeographicMapCellHistoryFactory
import "../../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper

