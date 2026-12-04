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

class BasicGeographicMapUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicGeographicMapUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_BasicGeographicMapUtil() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    super()
    initFields_BasicGeographicMapUtil()
  }
    

    static getInstance() {
        return BasicGeographicMapUtil.instance
    }
    

    getBorderingRow(direction, oldGeographicMapCellPosition) {
        var LOCATION_CHANGE = 1
        var jswitch0 = direction
        if (jswitch0 == 0) {
                return oldGeographicMapCellPosition.getRow()
        } else if (jswitch0 == 1) {
                return oldGeographicMapCellPosition.getRow()
        } else if (jswitch0 == 2) {
                return (oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE)
        } else if (jswitch0 == 3) {
                return (oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE)
        } else {
                Fiber.abort(JR.exception("Exception", "Only Four Directions"))
        }
    }
    

    getBorderingColumn(direction, oldGeographicMapCellPosition) {
        var LOCATION_CHANGE = 1
        var jswitch1 = direction
        if (jswitch1 == 0) {
                return (oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE)
        } else if (jswitch1 == 1) {
                return (oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE)
        } else if (jswitch1 == 2) {
                return oldGeographicMapCellPosition.getColumn()
        } else if (jswitch1 == 3) {
                return oldGeographicMapCellPosition.getColumn()
        } else {
                Fiber.abort(JR.exception("Exception", "Only Four Directions"))
        }
    }
    

    isSameCellPosition(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        var fromColumn = fromGeographicMapCellPosition.getColumn()
        var fromRow = fromGeographicMapCellPosition.getRow()
        var goColumn = toGeographicMapCellPosition.getColumn()
        var goRow = toGeographicMapCellPosition.getRow()
        if (((fromColumn == goColumn) && (fromRow == goRow))) {
            return true
        } else {
            return false
        }
    }
    

    createAllBinaryTiledLayerArray(geographicMapInterfaceArray) {
        var tiledLayerArray = List.filled(geographicMapInterfaceArray.count, null)
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0)
    }
    

    getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, startIndex) {
        var geographicMapInterface = null
        var size = geographicMapInterfaceArray.count
        var count = 0
        if (true) {
            var index = JR.i32(size + startIndex)
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= startIndex))) break
            geographicMapInterface = geographicMapInterfaceArray[index]
            tiledLayerArray[Fn.new {
var jold = count
count = JR.i32(jold + 1)
return jold
}.call()] = geographicMapInterface.getAllBinaryTiledLayer()
            }
        }
        return tiledLayerArray
    }
    

    move(geographicMapInterfaceArray, dx, dy) {
        var geographicMapInterface = null
        var size = geographicMapInterfaceArray.count
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy)
            }
        }
    }
    

    setPosition(geographicMapInterfaceArray, x, y) {
        var geographicMapInterface = null
        var size = geographicMapInterfaceArray.count
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP())
            }
        }
    }
}

import "../../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./BasicGeographicMap" for BasicGeographicMap

