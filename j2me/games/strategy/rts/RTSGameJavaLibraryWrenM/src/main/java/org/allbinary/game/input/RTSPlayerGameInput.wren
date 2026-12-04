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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./PlayerGameInput" for PlayerGameInput

class RTSPlayerGameInput is PlayerGameInput {
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  removeInputProcessorArray { _removeInputProcessorArray }
  removeInputProcessorArray=(value) { _removeInputProcessorArray = value }
  inputList { _inputList }
  inputList=(value) { _inputList = value }
  isSingleKeyProcessing { _isSingleKeyProcessing }
  isSingleKeyProcessing=(value) { _isSingleKeyProcessing = value }
  gameCanvas { _gameCanvas }
  gameCanvas=(value) { _gameCanvas = value }
  motionGestureInputList { _motionGestureInputList }
  motionGestureInputList=(value) { _motionGestureInputList = value }
  scrollPlayerGameInput { _scrollPlayerGameInput }
  scrollPlayerGameInput=(value) { _scrollPlayerGameInput = value }
  selectedRTSLayerPlayerGameInput { _selectedRTSLayerPlayerGameInput }
  selectedRTSLayerPlayerGameInput=(value) { _selectedRTSLayerPlayerGameInput = value }
  towerInfoPaintable { _towerInfoPaintable }
  towerInfoPaintable=(value) { _towerInfoPaintable = value }
  rtsPlayerLayerInterface { _rtsPlayerLayerInterface }
  rtsPlayerLayerInterface=(value) { _rtsPlayerLayerInterface = value }
  layerPositionFinderInterface { _layerPositionFinderInterface }
  layerPositionFinderInterface=(value) { _layerPositionFinderInterface = value }
  selectedRtsFormInput { _selectedRtsFormInput }
  selectedRtsFormInput=(value) { _selectedRtsFormInput = value }

  initFields_RTSPlayerGameInput() {
    _inputProcessorArray = null
    _removeInputProcessorArray = null
    _inputList = null
    _isSingleKeyProcessing = false
    _gameCanvas = null
    _motionGestureInputList = null
    _scrollPlayerGameInput = null
    _selectedRTSLayerPlayerGameInput = null
    _towerInfoPaintable = null
    _rtsPlayerLayerInterface = null
    _layerPositionFinderInterface = null
    _selectedRtsFormInput = null
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _removeInputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        
        _isSingleKeyProcessing = (Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS))
        
        _motionGestureInputList = BasicArrayListD.new()
        
        
        
        
        
        _selectedRtsFormInput = NullRTSFormInputFactory.getInstance()
  }
    

    construct new(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) {
        super(inputList, BasicArrayListD.new(), playerInputId)
        initFields_RTSPlayerGameInput()
        this.initInputProcessors()
        _gameCanvas = gameCanvas
        _inputList = inputList
        _towerInfoPaintable = towerInfoPaintable
        _rtsPlayerLayerInterface = rtsPlayerLayerInterface
        _selectedRTSLayerPlayerGameInput = SelectedRTSLayersPlayerGameInput.new(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), _inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
        if ((_rtsPlayerLayerInterface != NullRTSLayer.NULL_RTS_LAYER)) {
            this.setSelectedRtsFormInput(_rtsPlayerLayerInterface.getRTSFormInput())
        }
        var geographicMapCompositeInterface = _gameCanvas.getLayerManager()
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _scrollPlayerGameInput = ScrollMapPlayerGameInput.new(geographicMapInterface, _inputList, playerInputId)
        _layerPositionFinderInterface = layerPositionFinderInterface
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        _selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        if ((_selectedRtsFormInput != NullRTSFormInputFactory.getInstance())) {
            _selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        }
    }
    

    onDisplayChangeEvent(displayChangeEvent) {
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent")
            this.getRTSLayerInfoPaintable().update()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e)
        }
    }
    

    left() {
        _rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.LEFT)
    }
    

    right() {
        _rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.RIGHT)
    }
    

    initInputProcessors() {
        _inputProcessorArray[Canvas.LEFT] = RTSPlayerLeftGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.KEY_NUM0] = _inputProcessorArray[Canvas.LEFT]
        _inputProcessorArray[Canvas.RIGHT] = RTSPlayerRightGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.KEY_POUND] = _inputProcessorArray[Canvas.RIGHT]
        _removeInputProcessorArray[Canvas.KEY_NUM1] = RTSPlayerFireGameInputProcessor.new(this)
        _removeInputProcessorArray[Canvas.KEY_NUM3] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        _removeInputProcessorArray[Canvas.KEY_NUM3] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        _removeInputProcessorArray[Canvas.LEFT] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        _removeInputProcessorArray[Canvas.RIGHT] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        _removeInputProcessorArray[Canvas.KEY_NUM0] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        _removeInputProcessorArray[Canvas.KEY_POUND] = _removeInputProcessorArray[Canvas.KEY_NUM1]
        GameInputProcessorUtil.init(_inputProcessorArray)
        GameInputProcessorUtil.init(_removeInputProcessorArray)
    }
    

    processInput(layerManager) {
        var jerror1 = Fiber.new {
            this.processMotionInput(layerManager)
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
                this.getScrollPlayerGameInput().processInputKey(key)
                this.getSelectedBuildingPlayerGameInput().processInputKey(key)
                _inputProcessorArray[key].processEvent(layerManager, gameKeyEvent)
                _removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent)
                }
            }
            if (this.isIsSingleKeyProcessing()) {
                this.clear()
            } else {
                this.update()
            }
        }.try()
        if (jerror1 != null) {
            var e = jerror1
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
        }
    }
    

    processMotionInput(layerManager) {
    }
    

    select(motionGestureEvent) {
        var point = motionGestureEvent.getCurrentPoint()
        var geographicMapCompositeInterface = _gameCanvas.getLayerManager()
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var x = (point.getX() + allBinaryTiledLayer.getXP())
        var y = (point.getY() + allBinaryTiledLayer.getYP())
        var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y)
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
            var layer = _layerPositionFinderInterface.getLayerInterface(geographicMapCellPosition)
            if ((layer == AllBinaryLayer.NULL_ALLBINARY_LAYER)) {
                layer = CollidableDestroyableDamageableLayer.getNullInstance()
            } else {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP())
            }
            var foundRTSLayer = layer
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition)
        } else {
            var commonLabels = CommonLabels.getInstance()
            this.logUtil.putF(StringMaker.new().append("Off Of Map -").append(commonLabels.WIDTH_LABEL).appendint(JR.i32(allBinaryTiledLayer.getWidth())).append(commonLabels.HEIGHT_LABEL).appendint(JR.i32(allBinaryTiledLayer.getHeight())).toString(), this, "select")
        }
    }
    

    setSelectedRTSLayer(rtsLayer, geographicMapCellPosition) {
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer)
    }
    

    paint(graphics) {
        var geographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition()
        var geographicMapCompositeInterface = _gameCanvas.getLayerManager()
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        graphics.setColor(BasicColorFactory.getInstance().GREEN.intValue())
        var list = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList()
        var width = 0
        var height = 0
        if ((list.size() > 0)) {
            if (true) {
                var index = JR.i32(list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var rtsLayer = list.get(index)
                width = rtsLayer.getWidth()
                height = rtsLayer.getHeight()
                graphics.drawRect((rtsLayer.getXP() - allBinaryTiledLayer.getXP()), (rtsLayer.getYP() - allBinaryTiledLayer.getYP()), width, height)
                }
            }
        } else if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var point = geographicMapCellPosition.getPoint()
            width = allBinaryTiledLayer.getCellWidth()
            height = allBinaryTiledLayer.getCellHeight()
            graphics.drawRect((point.getX() - allBinaryTiledLayer.getXP()), (point.getY() - allBinaryTiledLayer.getYP()), width, height)
        }
    }
    

    updatePaintable() {
    }
    

    getSelectedBuildingPlayerGameInput() {
        return _selectedRTSLayerPlayerGameInput
    }
    

    getSelectedRtsFormInput() {
        return _selectedRtsFormInput
    }
    

    setSelectedRtsFormInput(selectedRtsFormInput) {
        this.logUtil.putF(StringMaker.new().append("RTSFormInput: ").append(StringUtil.getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput")
        _selectedRtsFormInput = selectedRtsFormInput
    }
    

    getRtsPlayerLayerInterface() {
        return _rtsPlayerLayerInterface
    }
    

    getRTSLayerInfoPaintable() {
        return _towerInfoPaintable
    }
    

    getMotionGestureInputList() {
        return _motionGestureInputList
    }
    

    getGameCanvas() {
        return _gameCanvas
    }
    

    isIsSingleKeyProcessing() {
        return _isSingleKeyProcessing
    }
    

    getScrollPlayerGameInput() {
        return _scrollPlayerGameInput
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../org/allbinary/game/layer/RTSLayerInfoPaintable" for RTSLayerInfoPaintable
import "../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../org/allbinary/game/layer/NullRTSLayer" for NullRTSLayer
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/event/DisplayChangeEvent" for DisplayChangeEvent
import "../../../../org/allbinary/input/motion/gesture/observer/MotionGestureEvent" for MotionGestureEvent
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../org/allbinary/media/audio/SelectSound" for SelectSound
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "./GameInputProcessor" for GameInputProcessor
import "./InputFactory" for InputFactory
import "./ScrollMapPlayerGameInput" for ScrollMapPlayerGameInput
import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput
import "./LayerPositionFinderInterface" for LayerPositionFinderInterface
import "./SelectRTSLayerVisitorFactoryInterface" for SelectRTSLayerVisitorFactoryInterface
import "./RTSPlayerLeftGameInputProcessor" for RTSPlayerLeftGameInputProcessor
import "./RTSPlayerRightGameInputProcessor" for RTSPlayerRightGameInputProcessor
import "./RTSPlayerFireGameInputProcessor" for RTSPlayerFireGameInputProcessor
import "./GameInputProcessorUtil" for GameInputProcessorUtil

