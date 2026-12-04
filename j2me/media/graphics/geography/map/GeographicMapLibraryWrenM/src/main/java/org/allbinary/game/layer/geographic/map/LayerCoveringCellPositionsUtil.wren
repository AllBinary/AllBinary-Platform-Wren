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
// package org.allbinary.game.layer.geographic.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class LayerCoveringCellPositionsUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = LayerCoveringCellPositionsUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  cellPositionsUtil { _cellPositionsUtil }
  cellPositionsUtil=(value) { _cellPositionsUtil = value }

  initFields_LayerCoveringCellPositionsUtil() {
    _cellPositionsUtil = null
        _cellPositionsUtil = CellPositionsUtil.getInstance()
  }

  construct new() {
    super()
    initFields_LayerCoveringCellPositionsUtil()
  }
    

    static getInstance() {
        return LayerCoveringCellPositionsUtil.instance
    }
    

    getAllXY(geographicMapInterface, layerInterface, x, y, reusableList) {
        var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
    }
    

    getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList) {
        reusableList.clear()
        var columns = (layerInterface.getWidth() / geographicMapInterface.getAllBinaryTiledLayer().getCellWidth())
        var rows = (layerInterface.getHeight() / geographicMapInterface.getAllBinaryTiledLayer().getCellHeight())
        if ((columns == 0)) {
            columns = 1
        }
        if ((rows == 0)) {
            rows = 1
        }
        return _cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil" for CellPositionsUtil
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition

