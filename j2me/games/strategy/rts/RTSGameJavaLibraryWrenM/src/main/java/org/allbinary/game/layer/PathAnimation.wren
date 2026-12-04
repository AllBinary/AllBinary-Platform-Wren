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
import "../../../../org/allbinary/animation/Animation" for Animation

class PathAnimation is Animation {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  linePathAnimation { _linePathAnimation }
  linePathAnimation=(value) { _linePathAnimation = value }
  pathFindingLayer { _pathFindingLayer }
  pathFindingLayer=(value) { _pathFindingLayer = value }
  allBinaryGameLayerManagerP { _allBinaryGameLayerManagerP }
  allBinaryGameLayerManagerP=(value) { _allBinaryGameLayerManagerP = value }
  startColor { _startColor }
  startColor=(value) { _startColor = value }
  middleColor { _middleColor }
  middleColor=(value) { _middleColor = value }
  endColor { _endColor }
  endColor=(value) { _endColor = value }

  initFields_PathAnimation() {
    _logUtil = null
    _linePathAnimation = null
    _pathFindingLayer = null
    _allBinaryGameLayerManagerP = null
    _startColor = null
    _middleColor = null
    _endColor = null
        _logUtil = LogUtil.getInstance()
        
        
        _allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
        _startColor = BasicColorFactory.getInstance().RED
        _middleColor = BasicColorFactory.getInstance().BLUE
        _endColor = BasicColorFactory.getInstance().GREEN
  }
    

    construct new(pathFindingLayer, linePathAnimation) {
    super()
    initFields_PathAnimation()
        _pathFindingLayer = pathFindingLayer
        _linePathAnimation = linePathAnimation
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        _allBinaryGameLayerManagerP = allBinaryGameLayerManager
    }
    

    nextFrame() {
    }
    

    paintXY(graphics, x, y) {
        var jerror0 = Fiber.new {
            var waypointBehaviorBase = _pathFindingLayer.getWaypointBehavior()
            if ((waypointBehaviorBase != null)) {
                var geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory()
                var list = geographicMapCellHistory.getTracked()
                var size = list.size()
                if ((size > 0)) {
                    var geographicMapCompositeInterface = _allBinaryGameLayerManagerP
                    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    var geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    var nextPoint = null
                    var point = null
                    var start = JR.i32(size - 2)
                    if (true) {
                        var index = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                index = JR.i32(index + 1)
                            }
                            jfirst = false
                            if (!((index < JR.i32(size - 1)))) break
                        if ((index == start)) {
                            this.setBasicColorP(_startColor)
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                        } else if (geographicMapCellHistory.isVisited(geographicMapCellPosition)) {
                            this.setBasicColorP(_endColor)
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                        } else {
                            this.setBasicColorP(_middleColor)
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                        }
                        geographicMapCellPosition = list.get(index)
                        point = geographicMapCellPosition.getMidPoint()
                        geographicMapCellPosition = list.get(JR.i32(index + 1))
                        nextPoint = geographicMapCellPosition.getMidPoint()
                        _linePathAnimation.paint(graphics, point, nextPoint, tiledLayer)
                        }
                    }
                }
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            _logUtil.putF("Cleared Target", this, CanvasStrings.getInstance().PAINT)
        }
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/CanvasStrings" for CanvasStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./LinePathAnimation" for LinePathAnimation
import "./PathFindingLayerInterface" for PathFindingLayerInterface
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "./WaypointBehaviorBase" for WaypointBehaviorBase
import "./AllBinaryTiledLayer" for AllBinaryTiledLayer

