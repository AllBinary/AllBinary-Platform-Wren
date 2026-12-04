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
import "./RTSPlayerGameInput" for RTSPlayerGameInput

class HumanRTSPlayerGameInput is RTSPlayerGameInput {
  isDragging { _isDragging }
  isDragging=(value) { _isDragging = value }
  gameStateFactory { _gameStateFactory }
  gameStateFactory=(value) { _gameStateFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  PRESSED { _PRESSED }
  PRESSED=(value) { _PRESSED = value }
  RELEASED { _RELEASED }
  RELEASED=(value) { _RELEASED = value }
  touchButtonsBuilderFactory { _touchButtonsBuilderFactory }
  touchButtonsBuilderFactory=(value) { _touchButtonsBuilderFactory = value }
  notYoursGameNotificationEvent { _notYoursGameNotificationEvent }
  notYoursGameNotificationEvent=(value) { _notYoursGameNotificationEvent = value }
  selectedRtsLayer { _selectedRtsLayer }
  selectedRtsLayer=(value) { _selectedRtsLayer = value }
  startPoint { _startPoint }
  startPoint=(value) { _startPoint = value }
  endPoint { _endPoint }
  endPoint=(value) { _endPoint = value }
  POSSIBLE { _POSSIBLE }
  POSSIBLE=(value) { _POSSIBLE = value }
  AT { _AT }
  AT=(value) { _AT = value }
  METHOD { _METHOD }
  METHOD=(value) { _METHOD = value }
  ADDING { _ADDING }
  ADDING=(value) { _ADDING = value }
  SPACE { _SPACE }
  SPACE=(value) { _SPACE = value }
  multiSelectPaintable { _multiSelectPaintable }
  multiSelectPaintable=(value) { _multiSelectPaintable = value }

  initFields_HumanRTSPlayerGameInput() {
    _isDragging = false
    _gameStateFactory = null
    _rectangleCollisionUtil = null
    _touchMotionGestureFactory = null
    _PRESSED = null
    _RELEASED = null
    _touchButtonsBuilderFactory = null
    _notYoursGameNotificationEvent = null
    _selectedRtsLayer = null
    _startPoint = null
    _endPoint = null
    _POSSIBLE = null
    _AT = null
    _METHOD = null
    _ADDING = null
    _SPACE = null
    _multiSelectPaintable = null
        _isDragging = false
        _gameStateFactory = GameStateFactory.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _PRESSED = _touchMotionGestureFactory.PRESSED
        _RELEASED = _touchMotionGestureFactory.RELEASED
        
        
        _selectedRtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
        _startPoint = PointFactory.getInstance().ZERO_ZERO
        _endPoint = PointFactory.getInstance().ZERO_ZERO
        _POSSIBLE = "Possible: "
        _AT = "At: "
        _METHOD = "makeSelection"
        _ADDING = "Adding: "
        _SPACE = CommonSeps.getInstance().SPACE
        _multiSelectPaintable = MultiSelectPaintable.new()
  }
    

    construct new(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory) {
        super(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        initFields_HumanRTSPlayerGameInput()
        _touchButtonsBuilderFactory = touchButtonsBuilderFactory
        var basicColorFactory = BasicColorFactory.getInstance()
        _notYoursGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    processDraggingMotionInput(layerManager) {
        var motionGestureEvent = this.getMotionGestureInputList().get(JR.i32(this.getMotionGestureInputList().size() - 1))
        var motionGestureInput = motionGestureEvent.getMotionGesture()
        var rtsFormInput = this.getSelectedRtsFormInput()
        if ((motionGestureInput == _PRESSED)) {
            var point = motionGestureEvent.getCurrentPoint()
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                _isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
            }
        } else if ((motionGestureInput == _RELEASED)) {
            var point = motionGestureEvent.getCurrentPoint()
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
            } else if (rtsFormInput.isStickyItemSelected()) {
                var previousRtsFormInput = rtsFormInput
                this.select(motionGestureEvent)
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected()
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected()
            } else {
                this.select(motionGestureEvent)
            }
            rtsFormInput.setStickyItemSelected(false)
            rtsFormInput.setSelectedStickyItem(ABCustomItem.getNullInstance())
            rtsFormInput.setSelectedStickyItemIndex(-1)
            return true
        }
        return false
    }
    

    makeSelection() {
        var rtsLayerList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList
        var rectX1 = _startPoint.getX()
        var rectY1 = _startPoint.getY()
        var rectX2 = _endPoint.getX()
        var rectY2 = _endPoint.getY()
        if ((rectX1 > rectX2)) {
            rectX2 = rectX1
            rectX1 = _endPoint.getX()
        }
        if ((rectY1 > rectY2)) {
            rectY2 = rectY1
            rectY1 = _endPoint.getY()
        }
        var stringBuffer = StringMaker.new()
        stringBuffer.append(_AT)
        stringBuffer.appendint(rectX1)
        stringBuffer.append(_SPACE)
        stringBuffer.appendint(rectY1)
        stringBuffer.append(_SPACE)
        stringBuffer.appendint(rectX2)
        stringBuffer.append(_SPACE)
        stringBuffer.appendint(rectY2)
        this.logUtil.putF(stringBuffer.toString(), this, _METHOD)
        var rtsLayer = null
        if (true) {
            var index = JR.i32(rtsLayerList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            rtsLayer = rtsLayerList.get(index)
            stringBuffer.delete(0, stringBuffer.length())
            var viewPosition = rtsLayer.getViewPosition()
            stringBuffer.append(_POSSIBLE)
            stringBuffer.append(rtsLayer.getName())
            stringBuffer.append(_SPACE)
            stringBuffer.append(_AT)
            stringBuffer.appendint(JR.i32(((viewPosition.getX() + rtsLayer.getHalfWidth()))))
            stringBuffer.append(_SPACE)
            stringBuffer.appendint(JR.i32(((viewPosition.getY() + rtsLayer.getHalfHeight()))))
            this.logUtil.putF(stringBuffer.toString(), this, _METHOD)
            if (_rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, (viewPosition.getX() + rtsLayer.getHalfWidth()), (viewPosition.getY() + rtsLayer.getHalfHeight()))) {
                this.logUtil.putF(StringMaker.new().append(_ADDING).append(rtsLayer.getName()).toString(), this, _METHOD)
                rtsLayer.select()
                this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer)
            }
            }
        }
        var gameLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer()
        if ((gameLayer != CollidableDestroyableDamageableLayer.getNullInstance())) {
            var lastRTSLayer = gameLayer
            if ((lastRTSLayer.getScrollSelectionForm() != ScrollSelectionForm.getNullScrollSelectionForm())) {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput())
                this.setSelectedRtsLayer(lastRTSLayer)
            }
        }
        this.updatePaintable()
    }
    

    processSelectionBoxMotionInput(layerManager) {
        if (true) {
            var index = JR.i32(this.getMotionGestureInputList().size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var motionGestureEvent = this.getMotionGestureInputList().get(index)
            var motionGestureInput = motionGestureEvent.getMotionGesture()
            var point = motionGestureEvent.getCurrentPoint()
            if ((motionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                _startPoint = point
                _endPoint = point
            } else if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                _endPoint = point
                this.makeSelection()
                _startPoint = PointFactory.getInstance().ZERO_ZERO
                _endPoint = PointFactory.getInstance().ZERO_ZERO
            } else {
                _endPoint = point
            }
            }
        }
    }
    

    processMotionInput(layerManager) {
        if ((this.getMotionGestureInputList().size() > 0)) {
            var endDrag = this.processDraggingMotionInput(layerManager)
            if (!_isDragging) {
                this.processSelectionBoxMotionInput(layerManager)
            }
            if (endDrag) {
                _isDragging = false
            }
        }
        this.getMotionGestureInputList().clear()
    }
    

    setSelectedRtsFormInput(selectedRtsFormInput) {
        var logUtil = LogUtil.getInstance()
        this.logUtil.putF(StringMaker.new().append(CommonLabels.getInstance().START).append(StringUtil.getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput")
        super.setSelectedRtsFormInput(selectedRtsFormInput)
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance())
    }
    

    updateFormForLayer(rtsLayer) {
        var scrollSelectionForm = rtsLayer.getScrollSelectionForm()
        if (((scrollSelectionForm != ScrollSelectionForm.getNullScrollSelectionForm()) && (this.getRtsPlayerLayerInterface().getGroupInterface()[0] == rtsLayer.getGroupInterface()[0]))) {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
            this.setSelectedRtsLayer(rtsLayer)
        } else {
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
        }
    }
    

    updateForm(scrollSelectionForm, rtfFormInput) {
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm)
        this.setSelectedRtsFormInput(rtfFormInput)
    }
    

    setSelectedRTSLayer(rtSLayer, geographicMapCellPosition) {
        if (((rtSLayer != CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getRtsPlayerLayerInterface().getGroupInterface()[0] != rtSLayer.getGroupInterface()[0]))) {
            this.getRtsPlayerLayerInterface().add(ErrorSound.getInstance())
            GameNotificationEventHandler.getInstance().fireEvent(_notYoursGameNotificationEvent)
            return
        }
        var gameCanvas = this.getGameCanvas()
        if ((rtSLayer != CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound.getInstance())
            var rtsLayer = rtSLayer
            rtsLayer.select()
            this.updateFormForLayer(rtsLayer)
            if ((gameCanvas.getGameState() == _gameStateFactory.PLAYING_GAME_STATE)) {
                if (rtsLayer.isSelfUpgradeable()) {
                    gameCanvas.updateCurrentTouchInputFactory(RTSTouchButtonsBuilder.new())
                } else {
                    gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder.new())
                }
            } else {
                var endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder.new()
                if ((_touchButtonsBuilderFactory != null)) {
                    endLevelTouchButtonsBuilder.add(_touchButtonsBuilderFactory.getInstance())
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder)
            }
        } else {
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer")
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
            if ((gameCanvas.getGameState() == _gameStateFactory.PLAYING_GAME_STATE)) {
                gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder.new())
            } else {
                var endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder.new()
                if ((_touchButtonsBuilderFactory != null)) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(_touchButtonsBuilderFactory.getInstance())
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder)
            }
        }
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition)
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer)
        this.updatePaintable()
    }
    

    updatePaintable() {
        var list = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList()
        if ((list.size() > 1)) {
            var geographicMapCompositeInterface = this.getGameCanvas()
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            _multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
            _multiSelectPaintable.update(list)
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(_multiSelectPaintable)
        } else if ((list.size() == 1)) {
            var rtsLayer = list.get(0)
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable())
        } else {
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance())
        }
    }
    

    paint(graphics) {
        super.paint(graphics)
        if (((_startPoint != PointFactory.getInstance().ZERO_ZERO) && (_endPoint != PointFactory.getInstance().ZERO_ZERO))) {
            graphics.setColor(BasicColorFactory.getInstance().RED.intValue())
            var rectX1 = _startPoint.getX()
            var rectY1 = _startPoint.getY()
            var rectX2 = _endPoint.getX()
            var rectY2 = _endPoint.getY()
            if ((rectX1 > rectX2)) {
                rectX2 = rectX1
                rectX1 = _endPoint.getX()
            }
            if ((rectY1 > rectY2)) {
                rectY2 = rectY1
                rectY1 = _endPoint.getY()
            }
            graphics.drawRect(rectX1, rectY1, JR.i32(rectX2 - rectX1), JR.i32(rectY2 - rectY1))
        }
    }
    

    onMotionGestureEvent(motionGestureEvent) {
        this.getMotionGestureInputList().add(motionGestureEvent)
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent) {
    }
    

    getSelectedRtsLayer() {
        return _selectedRtsLayer
    }
    

    setSelectedRtsLayer(selectedRtsLayer) {
        _selectedRtsLayer = selectedRtsLayer
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/game/layer/MultiSelectPaintable" for MultiSelectPaintable
import "../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../org/allbinary/game/layer/RTSLayerInfoPaintable" for RTSLayerInfoPaintable
import "../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../org/allbinary/game/state/GameStateFactory" for GameStateFactory
import "../../../../org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder" for EndLevelNoBuildingSelectedTouchButtonsBuilder
import "../../../../org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder" for EndLevelTouchButtonsBuilder
import "../../../../org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder" for NoBuildingSelectedTouchButtonsBuilder
import "../../../../org/allbinary/input/motion/button/RTSTouchButtonsBuilder" for RTSTouchButtonsBuilder
import "../../../../org/allbinary/media/audio/SelectBuildingSound" for SelectBuildingSound
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" for NullInitUpdatePaintable
import "../../../../org/allbinary/input/motion/button/TouchButtonsBuilderFactory" for TouchButtonsBuilderFactory
import "../../../../org/allbinary/input/motion/gesture/MotionGestureInput" for MotionGestureInput
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" for BaseMotionGestureEventListener
import "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" for BasicMotionGesturesHandler
import "../../../../org/allbinary/input/motion/gesture/observer/MotionGestureEvent" for MotionGestureEvent
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "./LayerPositionFinderInterface" for LayerPositionFinderInterface
import "./SelectRTSLayerVisitorFactoryInterface" for SelectRTSLayerVisitorFactoryInterface

