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

import "../../../../../../../allbinary_java" for JObject, JException, JR

class DropCellPositionHistory is JObject {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = DropCellPositionHistory.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }
  cellPositionFactory { _cellPositionFactory }
  cellPositionFactory=(value) { _cellPositionFactory = value }
  positionList { _positionList }
  positionList=(value) { _positionList = value }
  layerList { _layerList }
  layerList=(value) { _layerList = value }

  initFields_DropCellPositionHistory() {
    _cellPositionFactory = null
    _positionList = null
    _layerList = null
        _cellPositionFactory = CellPositionFactory.getInstance()
        _positionList = BasicArrayListD.new()
        _layerList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_DropCellPositionHistory()
  }
    

    static getInstance() {
        return DropCellPositionHistory.SINGLETON
    }
    

    add(cellPosition, layerInterface) {
        _positionList.add(cellPosition)
        _layerList.add(layerInterface)
    }
    

    addAll(list, layerInterface) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            this.add(list.get(index), layerInterface)
            }
        }
    }
    

    remove(cellPosition) {
        var index = _positionList.indexOf(cellPosition)
        if ((index >= 0)) {
            _positionList.removeAt(index)
            _layerList.removeAt(index)
        }
    }
    

    removeAll(layerInterface) {
        var index = 0
        while ((index != -1)) {
            index = _layerList.indexOf(layerInterface)
            if ((index >= 0)) {
                _positionList.removeAt(index)
                _layerList.removeAt(index)
            }
        }
    }
    

    clear() {
        _positionList.clear()
        _layerList.clear()
    }
    

    isCellPositionWithDrop(cellPosition) {
        return _positionList.contains(cellPosition)
    }
    

    anyCellPositionWithDrop(list) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            if (this.isCellPositionWithDrop(list.get(index))) {
                return true
            }
            }
        }
        return false
    }
    

    getCellPositionWithDrop(list) {
        var cellPosition = null
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            cellPosition = list.get(index)
            if (this.isCellPositionWithDrop(cellPosition)) {
                return cellPosition
            }
            }
        }
        return _cellPositionFactory.NONE
    }
    

    getLayerInterface(cellPosition) {
        var index = _positionList.indexOf(cellPosition)
        if ((index >= 0)) {
            return _layerList.get(index)
        } else {
            return AllBinaryLayer.NULL_ALLBINARY_LAYER
        }
    }
}

import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../../../org/allbinary/graphics/CellPositionFactory" for CellPositionFactory
import "../../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer

