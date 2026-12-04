/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase

class GeographicMapCellPositionArea is GeographicMapCellPositionAreaBase {
  cellPositionsUtil { _cellPositionsUtil }
  cellPositionsUtil=(value) { _cellPositionsUtil = value }
  layerCoveringCellPositionsUtil { _layerCoveringCellPositionsUtil }
  layerCoveringCellPositionsUtil=(value) { _layerCoveringCellPositionsUtil = value }
  reusableOccupyingGeographicMapCellPositionList { _reusableOccupyingGeographicMapCellPositionList }
  reusableOccupyingGeographicMapCellPositionList=(value) { _reusableOccupyingGeographicMapCellPositionList = value }
  reusableSurroundingGeographicMapCellPositionList { _reusableSurroundingGeographicMapCellPositionList }
  reusableSurroundingGeographicMapCellPositionList=(value) { _reusableSurroundingGeographicMapCellPositionList = value }
  surroundingCircularIndexUtil { _surroundingCircularIndexUtil }
  surroundingCircularIndexUtil=(value) { _surroundingCircularIndexUtil = value }
  layerInterface { _layerInterface }
  layerInterface=(value) { _layerInterface = value }
  LIST { _LIST }
  LIST=(value) { _LIST = value }
  occupyingGeographicMapCellPositionList { _occupyingGeographicMapCellPositionList }
  occupyingGeographicMapCellPositionList=(value) { _occupyingGeographicMapCellPositionList = value }
  surroundingGeographicMapCellPositionList { _surroundingGeographicMapCellPositionList }
  surroundingGeographicMapCellPositionList=(value) { _surroundingGeographicMapCellPositionList = value }

  initFields_GeographicMapCellPositionArea() {
    _cellPositionsUtil = null
    _layerCoveringCellPositionsUtil = null
    _reusableOccupyingGeographicMapCellPositionList = null
    _reusableSurroundingGeographicMapCellPositionList = null
    _surroundingCircularIndexUtil = null
    _layerInterface = null
    _LIST = null
    _occupyingGeographicMapCellPositionList = null
    _surroundingGeographicMapCellPositionList = null
        _cellPositionsUtil = CellPositionsUtil.getInstance()
        _layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance()
        _reusableOccupyingGeographicMapCellPositionList = BasicArrayListS.new(4)
        _reusableSurroundingGeographicMapCellPositionList = BasicArrayListS.new(12)
        _surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0)
        
        _LIST = BasicArrayListUtil.getInstance().getImmutableInstance()
        _occupyingGeographicMapCellPositionList = _LIST
        _surroundingGeographicMapCellPositionList = _LIST
  }
    

    construct new(layerInterface) {
    super()
    initFields_GeographicMapCellPositionArea()
        _layerInterface = layerInterface
    }
    

    update(geographicMapInterface) {
        _occupyingGeographicMapCellPositionList = _layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, _layerInterface, _layerInterface.getXP(), _layerInterface.getYP(), _reusableOccupyingGeographicMapCellPositionList)
        _surroundingGeographicMapCellPositionList = _cellPositionsUtil.getAllSurrounding(geographicMapInterface, _occupyingGeographicMapCellPositionList, _reusableSurroundingGeographicMapCellPositionList)
        _surroundingCircularIndexUtil.setSize(_surroundingGeographicMapCellPositionList.size())
    }
    

    getOccupyingGeographicMapCellPositionList() {
        return _occupyingGeographicMapCellPositionList
    }
    

    getSurroundingGeographicMapCellPositionList() {
        return _surroundingGeographicMapCellPositionList
    }
    

    getNextSurroundingGeographicMapCellPosition() {
        var geographicMapCellPosition = _surroundingGeographicMapCellPositionList.get(_surroundingCircularIndexUtil.getIndex())
        _surroundingCircularIndexUtil.next()
        return geographicMapCellPosition
    }
}

import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/CircularIndexUtil" for CircularIndexUtil
import "../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil" for LayerCoveringCellPositionsUtil
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil" for CellPositionsUtil
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil

