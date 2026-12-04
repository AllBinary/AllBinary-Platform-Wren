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

class GeographicMapCellHistory is JObject {
    static NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY {
    if (__NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY_set == null) {
      __NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY_set = true
      __NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = List.filled(0, null)
    }
    return __NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
  }
  static NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY=(value) {
    __NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY_set = true
    __NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  booleanFactory { _booleanFactory }
  booleanFactory=(value) { _booleanFactory = value }
  list { _list }
  list=(value) { _list = value }
  visitedList { _visitedList }
  visitedList=(value) { _visitedList = value }
  MISSED_INFO { _MISSED_INFO }
  MISSED_INFO=(value) { _MISSED_INFO = value }
  animation { _animation }
  animation=(value) { _animation = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  totalVisited { _totalVisited }
  totalVisited=(value) { _totalVisited = value }
  halfWidth { _halfWidth }
  halfWidth=(value) { _halfWidth = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }
  RED { _RED }
  RED=(value) { _RED = value }

  initFields_GeographicMapCellHistory() {
    _logUtil = null
    _booleanFactory = null
    _list = null
    _visitedList = null
    _MISSED_INFO = null
    _animation = null
    _myFontProcessor = null
    _totalVisited = 0
    _halfWidth = 0
    _fontHeight = 0
    _RED = 0
        _logUtil = LogUtil.getInstance()
        _booleanFactory = BooleanFactory.getInstance()
        
        
        _MISSED_INFO = "Missed"
        _animation = TextAnimation.new(_MISSED_INFO, AnimationBehavior.getInstance())
        _myFontProcessor = UpdateMyFontProcessor.new(this)
        _totalVisited = 0
        _halfWidth = 0
        _fontHeight = 0
        _RED = BasicColorFactory.getInstance().RED.intValue()
  }
    

    construct new() {
    super()
    initFields_GeographicMapCellHistory()
        _list = BasicArrayListD.new()
        _visitedList = BasicArrayListD.new()
        this.init()
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        _fontHeight = font.getHeight()
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    getTotalVisited() {
        return _totalVisited
    }
    

    getTotalNotVisited() {
        return JR.i32(this.getSize() - _totalVisited)
    }
    

    getSize() {
        return _list.size()
    }
    

    trackAll(list) {
        var size = list.size()
        _list.ensureCapacity(size)
        _visitedList.ensureCapacity(size)
        var geographicMapCellPosition = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            geographicMapCellPosition = list.get(index)
            this.track(geographicMapCellPosition)
            }
        }
    }
    

    track(geographicMapCellPosition) {
        if (!_list.contains(geographicMapCellPosition)) {
            _list.add(geographicMapCellPosition)
            _visitedList.add(_booleanFactory.FALSE)
        }
    }
    

    getTracked() {
        return _list
    }
    

    getVisited() {
        return _visitedList
    }
    

    getAfterIfNotLast(geographicMapCellPosition) {
        var localList = _list
        var index = localList.indexOf(geographicMapCellPosition)
        if ((localList.size() > JR.i32(index + 1))) {
            return localList.get(JR.i32(index + 1))
        }
        return geographicMapCellPosition
    }
    

    getFirstUnvisited() {
        var localList = _list
        var localVisitedList = _visitedList
        var size = localVisitedList.size()
        var value = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            value = _visitedList.get(index)
            if ((value == _booleanFactory.FALSE)) {
                return localList.get(index)
            }
            }
        }
        return localList.get(0)
    }
    

    getFirstUnvisitedIndex() {
        var localVisitedList = _visitedList
        var size = localVisitedList.size()
        var value = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            value = _visitedList.get(index)
            if ((value == _booleanFactory.FALSE)) {
                return index
            }
            }
        }
        return 0
    }
    

    getInPathButNotTracked(pathList) {
        var inPathButNotTrackedList = BasicArrayListD.new()
        var localList = _list
        var size = pathList.size()
        var geographicMapCellPosition = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            geographicMapCellPosition = pathList.get(index)
            if (!localList.contains(geographicMapCellPosition)) {
                inPathButNotTrackedList.add(geographicMapCellPosition)
            }
            }
        }
        return inPathButNotTrackedList
    }
    

    isVisited(geographicMapCellPosition) {
        var index = _list.indexOf(geographicMapCellPosition)
        if ((index != -1)) {
            var value = _visitedList.get(index)
            if ((value == _booleanFactory.TRUE)) {
                return true
            }
        } else {
        }
        return false
    }
    

    visit(geographicMapCellPosition) {
        var index = _list.indexOf(geographicMapCellPosition)
        var value = null
        if ((index != -1)) {
            value = _visitedList.get(index)
            var TRUE = _booleanFactory.TRUE
            if ((value != TRUE)) {
                _visitedList.set(index, TRUE)
                _totalVisited = JR.i32(_totalVisited + 1)
                return true
            }
        } else {
        }
        return false
    }
    

    isAllVisited() {
        if ((_totalVisited == JR.i32(this.getSize() - 1))) {
            return true
        } else {
            return false
        }
    }
    

    isAllVisited2() {
        if ((_totalVisited == this.getSize())) {
            return true
        } else {
            return false
        }
    }
    

    isPortionVisited(basicDecimal) {
        var size = this.getSize()
        var numberRequired = JR.idiv((JR.shl(size, basicDecimal.getScaledFactor())), JR.i32(basicDecimal.getUnscaled()))
        var numberNotVisited = JR.i32(JR.i32(this.getSize() - 1) - _totalVisited)
        if ((JR.i32(size - numberNotVisited) > numberRequired)) {
            return true
        } else {
            return false
        }
    }
    

    reset() {
        var localVisitedList = _visitedList
        var localFalseBoolean = _booleanFactory.FALSE
        var size = localVisitedList.size()
        if (true) {
            var index = JR.i32(size - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            localVisitedList.set(index, localFalseBoolean)
            }
        }
        _totalVisited = 0
    }
    

    paintNotVisitedRelativeToPoint(graphics, tiledLayer, point) {
        var x = (point.getX() - tiledLayer.getXP())
        var y = (point.getY() - tiledLayer.getYP())
        if ((_halfWidth == 0)) {
            _halfWidth = (JR.shr(graphics.getFont().stringWidth(_MISSED_INFO), 1))
        }
        var height = JR.i32(2 * _fontHeight)
        _animation.paintXY(graphics, JR.i32(x + _halfWidth), JR.i32(y + (height)))
    }
    

    paintNotVisited(graphics, geographicMapInterface) {
        var jerror0 = Fiber.new {
            _myFontProcessor.process(graphics)
            graphics.setColor(_RED)
            var localVisitedList = _visitedList
            var size = localVisitedList.size()
            var geographicMapCellPosition = null
            var isCellVisitedBoolean = null
            if (true) {
                var index = size
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
                geographicMapCellPosition = _list.get(index)
                isCellVisitedBoolean = localVisitedList.get(index)
                if (!isCellVisitedBoolean.booleanValue()) {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint())
                }
                }
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e)
        }
    }
    

    init() {
        _list.clear()
        _visitedList.clear()
        _totalVisited = 0
    }
}

import "../../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../../org/allbinary/animation/Animation" for Animation
import "../../../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../../../org/allbinary/animation/text/TextAnimation" for TextAnimation
import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../../org/allbinary/graphics/font/UpdateMyFontInterface" for UpdateMyFontInterface
import "../../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../../../org/allbinary/logic/math/BasicDecimal" for BasicDecimal
import "../../../../../../java/lang/Boolean" for Boolean
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./BasicGeographicMap" for BasicGeographicMap

