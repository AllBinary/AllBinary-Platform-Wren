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

class SelectedRTSLayersPlayerGameInput is PlayerGameInput {
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  list { _list }
  list=(value) { _list = value }
  isSingleKeyProcessing { _isSingleKeyProcessing }
  isSingleKeyProcessing=(value) { _isSingleKeyProcessing = value }
  selectedRTSLayersList { _selectedRTSLayersList }
  selectedRTSLayersList=(value) { _selectedRTSLayersList = value }
  preSelectedRTSLayersList { _preSelectedRTSLayersList }
  preSelectedRTSLayersList=(value) { _preSelectedRTSLayersList = value }
  paintSelectedRTSLayersList { _paintSelectedRTSLayersList }
  paintSelectedRTSLayersList=(value) { _paintSelectedRTSLayersList = value }
  rtsPlayerLayerInterface { _rtsPlayerLayerInterface }
  rtsPlayerLayerInterface=(value) { _rtsPlayerLayerInterface = value }
  selectRTSLayerVisitorInterface { _selectRTSLayerVisitorInterface }
  selectRTSLayerVisitorInterface=(value) { _selectRTSLayerVisitorInterface = value }
  upgradeGameNotificationEvent { _upgradeGameNotificationEvent }
  upgradeGameNotificationEvent=(value) { _upgradeGameNotificationEvent = value }
  noMoneyGameNotificationEvent { _noMoneyGameNotificationEvent }
  noMoneyGameNotificationEvent=(value) { _noMoneyGameNotificationEvent = value }
  downgradeGameNotificationEvent { _downgradeGameNotificationEvent }
  downgradeGameNotificationEvent=(value) { _downgradeGameNotificationEvent = value }

  initFields_SelectedRTSLayersPlayerGameInput() {
    _inputProcessorArray = null
    _list = null
    _isSingleKeyProcessing = false
    _selectedRTSLayersList = null
    _preSelectedRTSLayersList = null
    _paintSelectedRTSLayersList = null
    _rtsPlayerLayerInterface = null
    _selectRTSLayerVisitorInterface = null
    _upgradeGameNotificationEvent = null
    _noMoneyGameNotificationEvent = null
    _downgradeGameNotificationEvent = null
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        
        _isSingleKeyProcessing = (Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS))
        _selectedRTSLayersList = BasicArrayListD.new()
        _preSelectedRTSLayersList = BasicArrayListD.new()
        _paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
        
        
        
        
        
  }
    

    construct new(towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface) {
        super(list, BasicArrayListD.new(), playerInputId)
        initFields_SelectedRTSLayersPlayerGameInput()
        this.initInputProcessors()
        _rtsPlayerLayerInterface = rtsPlayerLayerInterface
        _list = list
        _selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create(this)
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var basicColorFactory = BasicColorFactory.getInstance()
        _upgradeGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _noMoneyGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _downgradeGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    isSelected(rtsLayer) {
        if (_selectedRTSLayersList.contains(rtsLayer)) {
            return true
        } else {
            return false
        }
    }
    

    upgrade() {
        var anyChanged = false
        if (true) {
            var index = JR.i32(_selectedRTSLayersList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rtsLayer = _selectedRTSLayersList.get(index)
            if (rtsLayer.isUpgradeable()) {
                var capital = _rtsPlayerLayerInterface.getCapital()
                var upgradeCost = rtsLayer.getUpgradeCost()
                if ((upgradeCost <= capital.getTotalMoney())) {
                    anyChanged = true
                    _rtsPlayerLayerInterface.add(UpgradeSound.getInstance())
                    rtsLayer.upgrade()
                    capital.removeMoney(upgradeCost)
                    if (!_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(_upgradeGameNotificationEvent)
                    }
                } else {
                    _rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                    if (!_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(_noMoneyGameNotificationEvent)
                    }
                }
            }
            }
        }
        if (anyChanged) {
            var rtsPlayerGameInput = (_rtsPlayerLayerInterface.getPlayerGameInput())
            rtsPlayerGameInput.updatePaintable()
        }
    }
    

    downgrade() {
        var anyChanged = false
        if (true) {
            var index = _selectedRTSLayersList.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            var rtsLayer = _selectedRTSLayersList.get(index)
            if (rtsLayer.isDowngradeable()) {
                anyChanged = true
                _rtsPlayerLayerInterface.add(DowngradeSound.getInstance())
                var downgradeCost = rtsLayer.getDowngradeCost()
                rtsLayer.downgrade()
                var capital = _rtsPlayerLayerInterface.getCapital()
                capital.addMoney(downgradeCost)
                if (!_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_downgradeGameNotificationEvent)
                }
            }
            }
        }
        if (anyChanged) {
            var rtsPlayerGameInput = (_rtsPlayerLayerInterface.getPlayerGameInput())
            rtsPlayerGameInput.updatePaintable()
        }
    }
    

    initInputProcessors() {
        _inputProcessorArray[Canvas.KEY_NUM1] = SelectedRTSLayersPlayerUpgradeGameInputProcessor.new(this)
        _inputProcessorArray[Canvas.KEY_NUM3] = SelectedRTSLayersPlayerDowngradeGameInputProcessor.new(this)
        GameInputProcessorUtil.init(_inputProcessorArray)
    }
    

    processInputKey(key) {
        if ((_selectedRTSLayersList != null)) {
            _inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)
        }
    }
    

    processInput(layerManager) {
        var jerror0 = Fiber.new {
            var size = _list.size()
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
                var gameKeyEvent = _list.get(index)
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
    

    getSelectedBasicArrayList() {
        return _selectedRTSLayersList
    }
    

    addSelectedRTSLayer(selectedLayer) {
        _paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
        if ((selectedLayer == CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.deselectAll()
            _selectedRTSLayersList.clear()
        } else {
            if (!_selectedRTSLayersList.contains(selectedLayer)) {
                _selectedRTSLayersList.add(selectedLayer)
            }
        }
        _paintSelectedRTSLayersList = _selectedRTSLayersList
    }
    

    setSelectedRTSLayer(selectedLayer) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Selected Layer: ")
        if ((selectedLayer != null)) {
            stringBuffer.append(selectedLayer.getName())
        }
        this.logUtil.putF(stringBuffer.toString(), this, "setSelectedRTSLayer")
        _paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
        _selectRTSLayerVisitorInterface.visit(selectedLayer)
        this.deselectAll()
        if ((_selectedRTSLayersList.size() > 0)) {
            this.getPreSelectedRTSLayersList().clear()
            var tempList = this.getPreSelectedRTSLayersList()
            _preSelectedRTSLayersList = _selectedRTSLayersList
            _selectedRTSLayersList = tempList
            this.logUtil.putF(StringMaker.new().append("Preselected: ").append(_preSelectedRTSLayersList.toString()).toString(), this, "setSelectedRTSLayer")
        }
        if ((selectedLayer != CollidableDestroyableDamageableLayer.getNullInstance())) {
            _selectedRTSLayersList.add(selectedLayer)
        }
        _paintSelectedRTSLayersList = _selectedRTSLayersList
    }
    

    getLastSelectedRtsLayer() {
        if (this.isAnyRTSLayerSelected()) {
            return _selectedRTSLayersList.get(JR.i32(_selectedRTSLayersList.size() - 1))
        } else {
            return CollidableDestroyableDamageableLayer.getNullInstance()
        }
    }
    

    selectAllPreselected() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Select all Preselected: ")
        stringBuffer.append(_preSelectedRTSLayersList.toString())
        this.logUtil.putF(stringBuffer.toString(), this, "selectAllPreselected")
        if (true) {
            var index = JR.i32(_preSelectedRTSLayersList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rtsLayer = _preSelectedRTSLayersList.get(index)
            rtsLayer.select()
            }
        }
    }
    

    deselectAllPreselected() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Deselect all Preselected: ")
        stringBuffer.append(_preSelectedRTSLayersList.toString())
        this.logUtil.putF(stringBuffer.toString(), this, "deselectAllPreselected")
        if (true) {
            var index = JR.i32(_preSelectedRTSLayersList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rtsLayer = _preSelectedRTSLayersList.get(index)
            rtsLayer.deselect()
            }
        }
        _preSelectedRTSLayersList.clear()
    }
    

    deselectAll() {
        if (true) {
            var index = JR.i32(_selectedRTSLayersList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var rtsLayer = _selectedRTSLayersList.get(index)
            rtsLayer.deselect()
            }
        }
    }
    

    isAnyRTSLayerSelected() {
        if ((_selectedRTSLayersList.size() == 0)) {
            return false
        }
        return true
    }
    

    getPaintSelectedRTSLayersList() {
        return _paintSelectedRTSLayersList
    }
    

    getPreSelectedRTSLayersList() {
        return _preSelectedRTSLayersList
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../org/allbinary/game/layer/RTSLayerInfoPaintable" for RTSLayerInfoPaintable
import "../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../org/allbinary/media/audio/DowngradeSound" for DowngradeSound
import "../../../../org/allbinary/media/audio/UpgradeSound" for UpgradeSound
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/util/visitor/Visitor" for Visitor
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "./GameInputProcessor" for GameInputProcessor
import "./InputFactory" for InputFactory
import "./SelectRTSLayerVisitorFactoryInterface" for SelectRTSLayerVisitorFactoryInterface
import "./RTSPlayerGameInput" for RTSPlayerGameInput
import "./SelectedRTSLayersPlayerUpgradeGameInputProcessor" for SelectedRTSLayersPlayerUpgradeGameInputProcessor
import "./SelectedRTSLayersPlayerDowngradeGameInputProcessor" for SelectedRTSLayersPlayerDowngradeGameInputProcessor
import "./GameInputProcessorUtil" for GameInputProcessorUtil

