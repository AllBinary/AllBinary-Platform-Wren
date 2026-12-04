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
import "../../../../org/allbinary/canvas/Processor" for Processor

class MapSelectionGameInputProcessor is Processor {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gameCanvas { _gameCanvas }
  gameCanvas=(value) { _gameCanvas = value }
  raceTrackGeographicMapInterfaceFactoryInterface { _raceTrackGeographicMapInterfaceFactoryInterface }
  raceTrackGeographicMapInterfaceFactoryInterface=(value) { _raceTrackGeographicMapInterfaceFactoryInterface = value }
  preGameSelectorPaintable { _preGameSelectorPaintable }
  preGameSelectorPaintable=(value) { _preGameSelectorPaintable = value }
  inputTimeHelper { _inputTimeHelper }
  inputTimeHelper=(value) { _inputTimeHelper = value }
  playerGameInput { _playerGameInput }
  playerGameInput=(value) { _playerGameInput = value }
  lockedIndex { _lockedIndex }
  lockedIndex=(value) { _lockedIndex = value }
  abRunnable { _abRunnable }
  abRunnable=(value) { _abRunnable = value }

  initFields_MapSelectionGameInputProcessor() {
    _logUtil = null
    _gameCanvas = null
    _raceTrackGeographicMapInterfaceFactoryInterface = null
    _preGameSelectorPaintable = null
    _inputTimeHelper = null
    _playerGameInput = null
    _lockedIndex = 0
    _abRunnable = null
        _logUtil = LogUtil.getInstance()
        
        
        
        _inputTimeHelper = TimeDelayHelper.new(650)
        
        
        _abRunnable = MapSelectionGameInputProcessor_MapSelectionRunnable.new(this)
  }
    

    construct new(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex) {
    super()
    initFields_MapSelectionGameInputProcessor()
        _gameCanvas = gameCanvas
        _raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface
        _preGameSelectorPaintable = mapSelectorPaintable
        _playerGameInput = GameInputProcessorComposite.new("Map Selection", this)
        _lockedIndex = lockedIndex
    }
    

    process() {
        this.getPlayerGameInput().update()
    }
    

    onInput(list) {
        var size = list.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var anyType = list.get(index)
            var key = GameKeyEventUtil.getKey(anyType)
            if (((((key == Canvas.LEFT) || (key == Canvas.RIGHT)) || (key == Canvas.UP)) || (key == Canvas.DOWN))) {
                if (_inputTimeHelper.isTimeTNT()) {
                    SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
                    _preGameSelectorPaintable.getPreGameSelectionForm().processInputKey(key)
                    break
                }
            } else if ((key == Canvas.KEY_NUM0)) {
                var selectedIndex = _preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex()
                if (((selectedIndex < _lockedIndex) || !LockedUtil.getInstance().isLocked())) {
                    if (!_abRunnable.isRunning()) {
                        _abRunnable.setRunning(true)
                        ThreadObjectUtil.getInstance().processThread(_abRunnable)
                    }
                    break
                } else {
                    LockedFeatureNotificationUtil.getInstance().fire()
                }
            }
            list.clear()
            }
        }
    }
    

    processInput(layerManager) {
    }
    

    initInputProcessors() {
    }
    

    getName() {
        return this.toString()
    }
    

    getPlayerGameInput() {
        return _playerGameInput
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil" for LockedFeatureNotificationUtil
import "../../../../org/allbinary/logic/system/security/licensing/LockedUtil" for LockedUtil
import "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../../org/allbinary/game/displayable/canvas/PreGameSelectorPaintable" for PreGameSelectorPaintable
import "../../../../org/allbinary/game/input/event/GameKeyEventHandler" for GameKeyEventHandler
import "../../../../org/allbinary/game/input/event/GameKeyEventUtil" for GameKeyEventUtil
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../org/allbinary/media/audio/SelectSound" for SelectSound
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" for MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
import "../../../../org/allbinary/thread/ABRunnable" for ABRunnable
import "../../../../org/allbinary/thread/ThreadObjectUtil" for ThreadObjectUtil
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "./GameInputProcessorInterface" for GameInputProcessorInterface
import "./PlayerGameInputCompositeInterface" for PlayerGameInputCompositeInterface
import "./PlayerGameInput" for PlayerGameInput
import "./GameInputProcessorComposite" for GameInputProcessorComposite

class MapSelectionGameInputProcessor_MapSelectionRunnable is ABRunnable {
  inputProcessor { _inputProcessor }
  inputProcessor=(value) { _inputProcessor = value }

  initFields_MapSelectionGameInputProcessor_MapSelectionRunnable() {
    _inputProcessor = null
            
  }
        

        construct new(inputProcessor) {
    super()
    initFields_MapSelectionGameInputProcessor_MapSelectionRunnable()
            _inputProcessor = inputProcessor
        }
        

        run() {
            var jerror0 = Fiber.new {
                this.setRunning(true)
                SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
                var track = (_inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex() + 1)
                var wave = _inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack(track)
                _inputProcessor.gameCanvas.getLayerManager().getGameInfo().setCurrentLevel(wave)
                _inputProcessor.gameCanvas.buildGameInit(false)
                GameKeyEventHandler.getInstance().removeListener(_inputProcessor.getPlayerGameInput())
                this.setRunning(false)
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                this.setRunning(false)
                var logUtil = LogUtil.getInstance()
                var commonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            }
        }
}

