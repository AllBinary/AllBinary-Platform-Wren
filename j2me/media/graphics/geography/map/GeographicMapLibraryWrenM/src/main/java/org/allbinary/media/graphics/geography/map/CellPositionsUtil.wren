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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class CellPositionsUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = CellPositionsUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  reusableSingleThreadedSurroundingList { _reusableSingleThreadedSurroundingList }
  reusableSingleThreadedSurroundingList=(value) { _reusableSingleThreadedSurroundingList = value }
  surroundArray { _surroundArray }
  surroundArray=(value) { _surroundArray = value }

  initFields_CellPositionsUtil() {
    _reusableSingleThreadedSurroundingList = null
    _surroundArray = null
        _reusableSingleThreadedSurroundingList = BasicArrayListS.new(8)
        _surroundArray = [[-1, -1], [0, -1], [1, -1], [-1, 1], [0, 1], [1, 1], [1, 0], [-1, 0]]
  }

  construct new() {
    super()
    initFields_CellPositionsUtil()
  }
    

    static getInstance() {
        return CellPositionsUtil.instance
    }
    

    getAll(geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList) {
        reusableList.clear()
        var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var lastColumn = (topRightGeographicMapCellPosition.getColumn() + columns)
        var lastRow = (topRightGeographicMapCellPosition.getRow() + rows)
        if (((((columns > 1) && (lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()))) || (((rows > 1) && (lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows()))))) {
            return reusableList
        }
        if (true) {
            var rowIndex = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    rowIndex = JR.i32(rowIndex + 1)
                }
                jfirst = false
                if (!((rowIndex < rows))) break
            if (true) {
                var columnIndex = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        columnIndex = JR.i32(columnIndex + 1)
                    }
                    jfirst = false
                    if (!((columnIndex < columns))) break
                var geographicMapCellPosition = geographicMapCellPositionFactory.getAt((topRightGeographicMapCellPosition.getColumn() + columnIndex), (topRightGeographicMapCellPosition.getRow() + rowIndex))
                reusableList.add(geographicMapCellPosition)
                }
            }
            }
        }
        return reusableList
    }
    

    getAllSurrounding(geographicMapInterface, occupyList, reusableList) {
        reusableList.clear()
        if (true) {
            var index = JR.i32(occupyList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var layerGeographicMapCellPosition = occupyList.get(index)
            var surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, _reusableSingleThreadedSurroundingList)
            if (true) {
                var index2 = JR.i32(surroundingGeographicMapCellPositionList.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 - 1)
                    }
                    jfirst = false
                    if (!((index2 >= 0))) break
                var geographicMapCellPosition = surroundingGeographicMapCellPositionList.get(index2)
                if ((!reusableList.contains(geographicMapCellPosition) && !occupyList.contains(geographicMapCellPosition))) {
                    reusableList.add(geographicMapCellPosition)
                }
                }
            }
            }
        }
        return reusableList
    }
    

    getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList) {
        reusableSurroundingList.clear()
        var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var row = 0
        var column = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < 8))) break
            column = (layerGeographicMapCellPosition.getColumn() + _surroundArray[index][0])
            row = (layerGeographicMapCellPosition.getRow() + _surroundArray[index][1])
            if (tiledLayer.isOnTileLayer(column, row)) {
                var geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                reusableSurroundingList.add(geographicMapCellPosition)
            }
            }
        }
        return reusableSurroundingList
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "./BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./BasicGeographicMap" for BasicGeographicMap

