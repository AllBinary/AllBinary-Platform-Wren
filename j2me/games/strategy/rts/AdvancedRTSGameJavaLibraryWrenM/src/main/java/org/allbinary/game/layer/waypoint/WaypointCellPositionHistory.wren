/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR

class WaypointCellPositionHistory is JObject {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = WaypointCellPositionHistory.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }
  positionList { _positionList }
  positionList=(value) { _positionList = value }
  layerList { _layerList }
  layerList=(value) { _layerList = value }

  initFields_WaypointCellPositionHistory() {
    _positionList = null
    _layerList = null
        _positionList = BasicArrayListD.new()
        _layerList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_WaypointCellPositionHistory()
  }
    

    static getInstance() {
        return WaypointCellPositionHistory.SINGLETON
    }
    

    add(cellPosition, layerInterface) {
        _positionList.add(cellPosition)
        _layerList.add(layerInterface)
    }
    

    addList(list, layerInterface) {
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
    

    removeLayer(layerInterface) {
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
    

    getLayerInterface(cellPosition) {
        var index = _positionList.indexOf(cellPosition)
        if ((index >= 0)) {
            return _layerList.get(index)
        } else {
            return AllBinaryLayer.NULL_ALLBINARY_LAYER
        }
    }
}

import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer

