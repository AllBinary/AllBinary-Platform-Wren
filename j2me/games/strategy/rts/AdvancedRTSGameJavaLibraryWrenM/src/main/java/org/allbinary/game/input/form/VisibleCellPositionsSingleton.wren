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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class VisibleCellPositionsSingleton is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = VisibleCellPositionsSingleton.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stationaryVisibleCellPositions { _stationaryVisibleCellPositions }
  stationaryVisibleCellPositions=(value) { _stationaryVisibleCellPositions = value }
  visibleCellPositions { _visibleCellPositions }
  visibleCellPositions=(value) { _visibleCellPositions = value }
  currentlyVisibleCellPositions { _currentlyVisibleCellPositions }
  currentlyVisibleCellPositions=(value) { _currentlyVisibleCellPositions = value }
  ALL_VISIBLE_TILEDLAYER { _ALL_VISIBLE_TILEDLAYER }
  ALL_VISIBLE_TILEDLAYER=(value) { _ALL_VISIBLE_TILEDLAYER = value }
  simpleTiledLayer { _simpleTiledLayer }
  simpleTiledLayer=(value) { _simpleTiledLayer = value }
  paintSimpleTiledLayer { _paintSimpleTiledLayer }
  paintSimpleTiledLayer=(value) { _paintSimpleTiledLayer = value }
  currentIndex { _currentIndex }
  currentIndex=(value) { _currentIndex = value }

  initFields_VisibleCellPositionsSingleton() {
    _stationaryVisibleCellPositions = null
    _visibleCellPositions = null
    _currentlyVisibleCellPositions = null
    _ALL_VISIBLE_TILEDLAYER = null
    _simpleTiledLayer = null
    _paintSimpleTiledLayer = null
    _currentIndex = 0
        _stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
        _visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
        _currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
        _ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer.new(0, 0, 0, 0)
        _simpleTiledLayer = _ALL_VISIBLE_TILEDLAYER
        _paintSimpleTiledLayer = _ALL_VISIBLE_TILEDLAYER
        _currentIndex = 0
  }
    

    static getInstance() {
        return VisibleCellPositionsSingleton.instance
    }
    

    construct new() {
    super()
    initFields_VisibleCellPositionsSingleton()
        LocalPlayerBuildingEventHandler.getInstance().addListenerInterface(this)
        ScrollMapEventHandler.getInstance().addListenerInterface(this)
    }
    

    init(simpleTiledLayer) {
        _paintSimpleTiledLayer = _ALL_VISIBLE_TILEDLAYER
        _currentIndex = 0
        var rows = simpleTiledLayer.getRows()
        var columns = simpleTiledLayer.getColumns()
        _stationaryVisibleCellPositions = JR.listOf(rows, Fn.new { List.filled(columns, 0) })
        _visibleCellPositions = JR.listOf(rows, Fn.new { List.filled(columns, 0) })
        _currentlyVisibleCellPositions = JR.listOf(rows, Fn.new { List.filled(columns, 0) })
        this.setSimpleTiledLayer(simpleTiledLayer)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onBuildingEvent(event) {
        _paintSimpleTiledLayer = _simpleTiledLayer
    }
    

    onMoveEvent(scrollMapEvent) {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy())
    }
    

    addStationaryCellPositions(list) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var cellPosition = list.get(index)
            _stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = JR.i32(_stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] + 1)
            }
        }
    }
    

    removeStationaryCellPositions(list) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var cellPosition = list.get(index)
            _stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = JR.i32(_stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] - 1)
            }
        }
    }
    

    update() {
        if ((_currentIndex == 0)) {
            var temp = _currentlyVisibleCellPositions
            _currentlyVisibleCellPositions = _visibleCellPositions
            _visibleCellPositions = temp
            if (true) {
                var index = JR.i32(_visibleCellPositions.count - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                if (true) {
                    var index2 = JR.i32(_visibleCellPositions[0].count - 1)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 - 1)
                        }
                        jfirst = false
                        if (!((index2 >= 0))) break
                    _visibleCellPositions[index][index2] = _stationaryVisibleCellPositions[index][index2]
                    }
                }
                }
            }
        }
        _currentIndex = JR.i32(_currentIndex + 1)
        if ((_currentIndex > 10)) {
            _currentIndex = 0
        }
    }
    

    shouldProcess() {
        if ((_currentIndex == 0)) {
            return true
        } else {
            return false
        }
    }
    

    addCellPositions(list) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var cellPosition = list.get(index)
            _visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = JR.i32(_visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] + 1)
            }
        }
    }
    

    isVisible(cellPosition) {
        if ((_visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] > 0)) {
            return true
        } else {
            return false
        }
    }
    

    move(dx, dy) {
        this.getSimpleTiledLayer().moveDXY(dx, dy)
    }
    

    paint(graphics) {
        _paintSimpleTiledLayer.paint(graphics, _currentlyVisibleCellPositions)
    }
    

    setSimpleTiledLayer(simpleTiledLayer) {
        _simpleTiledLayer = simpleTiledLayer
    }
    

    getSimpleTiledLayer() {
        return _simpleTiledLayer
    }
}

import "../../../../../javax/microedition/lcdui/game/SimpleTiledLayer" for SimpleTiledLayer
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent
import "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface" for BuildingEventListenerInterface
import "../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler" for LocalPlayerBuildingEventHandler
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../org/allbinary/layer/event/ScrollMapEvent" for ScrollMapEvent
import "../../../../../org/allbinary/layer/event/ScrollMapEventHandler" for ScrollMapEventHandler
import "../../../../../org/allbinary/layer/event/ScrollMapEventListenerInterface" for ScrollMapEventListenerInterface
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings

