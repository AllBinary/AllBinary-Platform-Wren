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
import "../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer

class MiniMapLayer is AllBinaryLayer {
  allBinaryTiledLayer { _allBinaryTiledLayer }
  allBinaryTiledLayer=(value) { _allBinaryTiledLayer = value }
  geographicMapCellPositionFactory { _geographicMapCellPositionFactory }
  geographicMapCellPositionFactory=(value) { _geographicMapCellPositionFactory = value }
  list { _list }
  list=(value) { _list = value }
  basicColorList { _basicColorList }
  basicColorList=(value) { _basicColorList = value }
  positionList { _positionList }
  positionList=(value) { _positionList = value }
  animationInterface { _animationInterface }
  animationInterface=(value) { _animationInterface = value }

  initFields_MiniMapLayer() {
    _allBinaryTiledLayer = null
    _geographicMapCellPositionFactory = null
    _list = null
    _basicColorList = null
    _positionList = null
    _animationInterface = null
        
        
        
        
        
        
  }
    

    construct new(geographicMapInterface, viewPosition) {
        super(StringUtil.getInstance().EMPTY_STRING, Rectangle.new(PointFactory.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition)
        initFields_MiniMapLayer()
        _allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        _geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        _animationInterface = CircleFilledAnimation.new(_allBinaryTiledLayer.getCellWidth(), _allBinaryTiledLayer.getCellHeight(), BasicColorFactory.getInstance().WHITE)
        _list = BasicArrayListD.new()
        _basicColorList = BasicArrayListD.new()
        _positionList = BasicArrayListD.new()
        GeographicMapCellPositionEventHandler.getInstance().addListener(this)
        this.init()
    }
    

    init() {
        _allBinaryTiledLayer.setPosition(this.x, this.y, this.z)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onRemoveGeographicMapCellPositionEvent(geographicMapCellPositionEvent) {
        var colorCompositeInterface = geographicMapCellPositionEvent.getSource()
        var index = _list.indexOf(colorCompositeInterface)
        if ((index >= 0)) {
            _list.removeAt(index)
            _basicColorList.removeAt(index)
            _positionList.removeAt(index)
        }
    }
    

    onGeographicMapCellPositionEvent(geographicMapCellPositionEvent) {
        var colorCompositeInterface = geographicMapCellPositionEvent.getSource()
        var layerIndex = -1
        var size = _list.size()
        var nextColorCompositeInterface = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextColorCompositeInterface = _list.get(index)
            if ((nextColorCompositeInterface == colorCompositeInterface)) {
                layerIndex = index
                break
            }
            }
        }
        var geographicMapCellPosition = _geographicMapCellPositionFactory.getInstance(geographicMapCellPositionEvent.getGeographicMapCellPosition())
        var point = geographicMapCellPosition.getPoint()
        if ((layerIndex == -1)) {
            _list.add(colorCompositeInterface)
            var basicColor = colorCompositeInterface.getBasicColorP()
            _basicColorList.add(basicColor)
            _positionList.add(point)
            layerIndex = JR.i32(_basicColorList.size() - 1)
        } else {
            _positionList.set(layerIndex, point)
        }
    }
    

    paintDots(graphics) {
        var localPositionList = _positionList
        var localBasicColorList = _basicColorList
        var length = localPositionList.size()
        var point = null
        var basicColor = null
        if (true) {
            var index = length
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            point = localPositionList.get(index)
            basicColor = localBasicColorList.get(index)
            graphics.setColor(basicColor.intValue())
            _animationInterface.setBasicColorP(basicColor)
            _animationInterface.paintXY(graphics, (point.getX() + this.x), (point.getY() + this.y))
            }
        }
    }
    

    paint(graphics) {
        _allBinaryTiledLayer.paint(graphics)
        this.paintDots(graphics)
    }
}

import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../../org/allbinary/animation/vector/CircleFilledAnimation" for CircleFilledAnimation
import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../../org/allbinary/graphics/color/ColorCompositeInterface" for ColorCompositeInterface
import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent" for GeographicMapCellPositionEvent
import "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler" for GeographicMapCellPositionEventHandler
import "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface" for GeographicMapCellPositionEventListenerInterface
import "../../../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase

