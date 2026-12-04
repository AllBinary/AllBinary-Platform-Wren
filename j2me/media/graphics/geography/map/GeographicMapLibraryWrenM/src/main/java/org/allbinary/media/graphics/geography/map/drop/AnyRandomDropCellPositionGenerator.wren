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
// package org.allbinary.media.graphics.geography.map.drop

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BaseDropCellPositionGenerator" for BaseDropCellPositionGenerator

class AnyRandomDropCellPositionGenerator is BaseDropCellPositionGenerator {
  list { _list }
  list=(value) { _list = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }

  initFields_AnyRandomDropCellPositionGenerator() {
    _list = null
    _geographicMapInterface = null
        _list = BasicArrayListD.new()
        _geographicMapInterface = NullUtil.getInstance().NULL_OBJECT
  }

  construct new() {
    super()
    initFields_AnyRandomDropCellPositionGenerator()
  }
    

    update(allBinaryGameLayerManager, geographicMapInterface) {
        _geographicMapInterface = geographicMapInterface
        var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var randomFactory = MyRandomFactory.getInstance()
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var total = (tiledLayer.getColumns() * tiledLayer.getRows())
        var randomColumn = 0
        var randomRow = 0
        var geographicMapCellPosition = null
        if (true) {
            var index = total
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns())
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows())
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow)
            if (this.isDropAllowedAt(geographicMapCellPosition)) {
                _list.add(geographicMapCellPosition)
            }
            }
        }
    }
    

    processTick(allBinaryLayerManager) {
    }
}

import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap

