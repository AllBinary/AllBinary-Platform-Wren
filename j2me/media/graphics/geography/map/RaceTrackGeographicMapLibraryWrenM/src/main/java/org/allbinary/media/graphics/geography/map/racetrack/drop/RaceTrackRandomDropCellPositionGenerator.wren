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
import "./RaceTrackDropCellPositionGenerator" for RaceTrackDropCellPositionGenerator

class RaceTrackRandomDropCellPositionGenerator is RaceTrackDropCellPositionGenerator {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = RaceTrackRandomDropCellPositionGenerator.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }
  myRandomFactory { _myRandomFactory }
  myRandomFactory=(value) { _myRandomFactory = value }
  cellsPerRowOrColumn { _cellsPerRowOrColumn }
  cellsPerRowOrColumn=(value) { _cellsPerRowOrColumn = value }
  totalCells { _totalCells }
  totalCells=(value) { _totalCells = value }
  rowArray { _rowArray }
  rowArray=(value) { _rowArray = value }
  columnArray { _columnArray }
  columnArray=(value) { _columnArray = value }
  cellWidth { _cellWidth }
  cellWidth=(value) { _cellWidth = value }
  cellHeight { _cellHeight }
  cellHeight=(value) { _cellHeight = value }

  initFields_RaceTrackRandomDropCellPositionGenerator() {
    _myRandomFactory = null
    _cellsPerRowOrColumn = 0
    _totalCells = 0
    _rowArray = null
    _columnArray = null
    _cellWidth = 0
    _cellHeight = 0
        _myRandomFactory = MyRandomFactory.getInstance()
        _cellsPerRowOrColumn = 3
        _totalCells = JR.i32(_cellsPerRowOrColumn * _cellsPerRowOrColumn)
        _rowArray = [0, 1, 2, 0, 1, 2, 0, 1, 2]
        _columnArray = [0, 0, 0, 1, 1, 1, 2, 2, 2]
        _cellWidth = 0
        _cellHeight = 0
  }
    

    static getInstance() {
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON
    }
    

    construct new() {
    super()
    initFields_RaceTrackRandomDropCellPositionGenerator()
    }
    

    update(allBinaryGameLayerManager, geographicMapInterface) {
        super.update(allBinaryGameLayerManager, geographicMapInterface)
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        _cellWidth = (tiledLayer.getCellWidth() / _cellsPerRowOrColumn)
        _cellHeight = (tiledLayer.getCellHeight() / _cellsPerRowOrColumn)
    }
    

    drop(allBinaryLayerManager, index) {
        var geographicMapCellPosition = this.list.get(index)
        var point = geographicMapCellPosition.getPoint()
        var randomCell = _myRandomFactory.getAbsoluteNextInt(_totalCells)
        var row = _rowArray[randomCell]
        var column = _columnArray[randomCell]
        var x = (point.getX() + (JR.i32(row * _cellWidth)))
        var y = (point.getY() + (JR.i32(column * _cellHeight)))
        var pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance().getRandomInstance()
        var tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer()
        var pickupLayer = PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, (tiledLayer.getZP() + 3))
        pickupLayer.setTiledLayer(tiledLayer)
        allBinaryLayerManager.append(pickupLayer)
    }
}

import "../../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface" for PickedUpLayerInterfaceFactoryInterface
import "../../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../../../org/allbinary/game/layer/drop/DropLayerFactory" for DropLayerFactory
import "../../../../../../../../org/allbinary/game/layer/pickup/PickupLayerCircularStaticPool" for PickupLayerCircularStaticPool
import "../../../../../../../../org/allbinary/game/layer/pickup/RaceTrackPickupLayer" for RaceTrackPickupLayer
import "../../../../../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition

