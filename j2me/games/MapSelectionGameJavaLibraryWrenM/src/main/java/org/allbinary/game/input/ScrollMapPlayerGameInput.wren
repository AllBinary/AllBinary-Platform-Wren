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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./PlayerGameInput" for PlayerGameInput

class ScrollMapPlayerGameInput is PlayerGameInput {
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  border { _border }
  border=(value) { _border = value }
  inputList { _inputList }
  inputList=(value) { _inputList = value }
  isSingleKeyProcessing { _isSingleKeyProcessing }
  isSingleKeyProcessing=(value) { _isSingleKeyProcessing = value }
  geographicMapInterface { _geographicMapInterface }
  geographicMapInterface=(value) { _geographicMapInterface = value }
  maxBottom { _maxBottom }
  maxBottom=(value) { _maxBottom = value }
  maxRight { _maxRight }
  maxRight=(value) { _maxRight = value }
  scrollMapEvent { _scrollMapEvent }
  scrollMapEvent=(value) { _scrollMapEvent = value }

  initFields_ScrollMapPlayerGameInput() {
    _inputProcessorArray = null
    _border = 0
    _inputList = null
    _isSingleKeyProcessing = false
    _geographicMapInterface = null
    _maxBottom = 0
    _maxRight = 0
    _scrollMapEvent = null
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _border = 150
        
        _isSingleKeyProcessing = (Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS))
        
        _maxBottom = 0
        _maxRight = 0
        _scrollMapEvent = ScrollMapEvent.new(this)
  }
    

    construct new(geographicMapInterface, list, playerInputId) {
        super(list, BasicArrayListD.new(), playerInputId)
        initFields_ScrollMapPlayerGameInput()
        this.initInputProcessors()
        _geographicMapInterface = geographicMapInterface
        _inputList = list
        this.init()
    }
    

    move(dx, dy) {
        var terrainTiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        terrainTiledLayer.moveDXY(-dx, -dy)
        _scrollMapEvent.setDxDy(-dx, -dy)
        ScrollMapEventHandler.getInstance().fireEvent(_scrollMapEvent)
    }
    

    init() {
        _maxBottom = this.getSpecialHeight()
        _maxRight = this.getSpecialWidth()
    }
    

    scrollMiddleX() {
        var terrainTiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo = DisplayInfoSingleton.getInstance()
        this.move(-terrainTiledLayer.getXP(), 0)
        if ((terrainTiledLayer.getWidth() < displayInfo.getLastWidth())) {
            var diffX = (JR.shr(((displayInfo.getLastWidth() - terrainTiledLayer.getWidth())), 1))
            this.move(-diffX, 0)
        } else {
            var diffX = (JR.shr(((terrainTiledLayer.getWidth() - displayInfo.getLastWidth())), 1))
            this.move(diffX, 0)
        }
    }
    

    scrollY(anchor) {
        var terrainTiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo = DisplayInfoSingleton.getInstance()
        if ((anchor == Graphics.TOP)) {
            this.logUtil.putF("Top", this, "scrollY")
        } else if ((anchor == Graphics.BOTTOM)) {
            this.logUtil.putF("Bottom", this, "scrollY")
            var diffY = ((terrainTiledLayer.getHeight() - displayInfo.getLastHeight()))
            this.move(0, diffY)
        } else if ((anchor == Graphics.VCENTER)) {
            this.logUtil.putF("Center", this, "scrollY")
            var diffY = (((terrainTiledLayer.getHeight() - displayInfo.getLastHeight())) / 2)
            this.move(0, diffY)
        } else {
            Fiber.abort(JR.exception("Exception", "No Such Anchor Supported"))
        }
    }
    

    up() {
        var y = (_geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10)
        if (this.keepOnMapMinY(y)) {
            this.move(0, -10)
        }
    }
    

    down() {
        var y = (-_geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10)
        if (this.keepOnMapMaxY(y)) {
            this.move(0, 10)
        }
    }
    

    right() {
        var x = (_geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10)
        if (this.keepOnMapMinX(x)) {
            this.move(10, 0)
        }
    }
    

    left() {
        var x = (-_geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10)
        if (this.keepOnMapMaxX(x)) {
            this.move(-10, 0)
        }
    }
    

    initInputProcessors() {
        _inputProcessorArray[Canvas.UP] = ScrollMapUpGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.DOWN] = ScrollMapDownGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.KEY_NUM9] = ScrollMapRightGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.KEY_NUM7] = ScrollMapLeftGameInputProcessor.new(this)
        GameInputProcessorUtil.init(_inputProcessorArray)
    }
    

    processInputKey(key) {
        _inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)
    }
    

    processInput(layerManager) {
        var jerror0 = Fiber.new {
            var size = _inputList.size()
            var key = 0
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var gameKeyEvent = _inputList.get(index)
                key = gameKeyEvent.getKey()
                this.processInputKey(key)
                }
            }
            if (_isSingleKeyProcessing) {
                this.clear()
            } else {
                this.update()
            }
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
        }
    }
    

    getSpecialHeight() {
        var terrainTiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo = DisplayInfoSingleton.getInstance()
        if ((terrainTiledLayer.getHeight() > displayInfo.getLastHeight())) {
            return (terrainTiledLayer.getHeight() - displayInfo.getLastHeight())
        } else {
            return ((displayInfo.getLastHeight() - terrainTiledLayer.getHeight()) + terrainTiledLayer.getCellHeight())
        }
    }
    

    getSpecialWidth() {
        var terrainTiledLayer = _geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo = DisplayInfoSingleton.getInstance()
        if ((terrainTiledLayer.getWidth() > displayInfo.getLastWidth())) {
            return (terrainTiledLayer.getWidth() - displayInfo.getLastWidth())
        } else {
            return ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) + terrainTiledLayer.getCellWidth())
        }
    }
    

    keepOnMapMaxY(newY) {
        var y = _geographicMapInterface.getAllBinaryTiledLayer().getYP()
        if ((y > JR.i32(_maxBottom + _border))) {
            return false
        } else {
            return true
        }
    }
    

    keepOnMapMinY(newY) {
        var y = _geographicMapInterface.getAllBinaryTiledLayer().getYP()
        if ((y < -_border)) {
            return false
        } else {
            return true
        }
    }
    

    keepOnMapMaxX(newX) {
        var x = _geographicMapInterface.getAllBinaryTiledLayer().getXP()
        if ((x < JR.i32(-_maxRight - _border))) {
            return false
        } else {
            return true
        }
    }
    

    keepOnMapMinX(newX) {
        var x = _geographicMapInterface.getAllBinaryTiledLayer().getXP()
        if ((x > _border)) {
            return false
        } else {
            return true
        }
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/layer/event/ScrollMapEvent" for ScrollMapEvent
import "../../../../org/allbinary/layer/event/ScrollMapEventHandler" for ScrollMapEventHandler
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GameInputProcessor" for GameInputProcessor
import "./InputFactory" for InputFactory
import "./ScrollMapUpGameInputProcessor" for ScrollMapUpGameInputProcessor
import "./ScrollMapDownGameInputProcessor" for ScrollMapDownGameInputProcessor
import "./ScrollMapRightGameInputProcessor" for ScrollMapRightGameInputProcessor
import "./ScrollMapLeftGameInputProcessor" for ScrollMapLeftGameInputProcessor
import "./GameInputProcessorUtil" for GameInputProcessorUtil

