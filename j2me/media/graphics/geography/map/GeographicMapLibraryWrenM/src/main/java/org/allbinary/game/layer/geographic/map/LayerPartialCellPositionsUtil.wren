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

class LayerPartialCellPositionsUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = LayerPartialCellPositionsUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_LayerPartialCellPositionsUtil() {
  }

  construct new() {
    super()
    initFields_LayerPartialCellPositionsUtil()
  }
    

    getAll(geographicMapInterface, layerInterface, reusableList) {
        reusableList.clear()
        var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP())
        var topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()), layerInterface.getYP())
        var bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), (layerInterface.getYP() + layerInterface.getHeight()))
        var bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()), (layerInterface.getYP() + layerInterface.getHeight()))
        if ((topLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            reusableList.add(topLeftGeographicMapCellPosition)
        }
        if (((topRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && (topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition))) {
            reusableList.add(topRightGeographicMapCellPosition)
        }
        if (((bottomLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomLeftGeographicMapCellPosition))) {
            reusableList.add(bottomLeftGeographicMapCellPosition)
        }
        if (((bottomRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomRightGeographicMapCellPosition))) {
            reusableList.add(bottomRightGeographicMapCellPosition)
        }
        return reusableList
    }
    

    getAllDXY(geographicMapInterface, layerInterface, dx, dy, reusableList) {
        reusableList.clear()
        var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + dx), (layerInterface.getYP() + dy))
        var topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(((layerInterface.getXP() + layerInterface.getWidth()) + dx), (layerInterface.getYP() + dy))
        var bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + dx), ((layerInterface.getYP() + layerInterface.getHeight()) + dy))
        var bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(((layerInterface.getXP() + layerInterface.getWidth()) + dx), ((layerInterface.getYP() + layerInterface.getHeight()) + dy))
        if ((topLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            reusableList.add(topLeftGeographicMapCellPosition)
        }
        if (((topRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && (topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition))) {
            reusableList.add(topRightGeographicMapCellPosition)
        }
        if (((bottomLeftGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomLeftGeographicMapCellPosition))) {
            reusableList.add(bottomLeftGeographicMapCellPosition)
        }
        if (((bottomRightGeographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomRightGeographicMapCellPosition))) {
            reusableList.add(bottomRightGeographicMapCellPosition)
        }
        return reusableList
    }
    

    static getInstance() {
        return LayerPartialCellPositionsUtil.instance
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory

