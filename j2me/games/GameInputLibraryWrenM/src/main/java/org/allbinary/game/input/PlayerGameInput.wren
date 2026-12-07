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

import "../../../../allbinary_java" for JObject, JException, JR
import "./GameInput" for GameInput

class PlayerGameInput is GameInput {
  javaClassName { "org.allbinary.game.input.PlayerGameInput" }

  gameInputStrings { _gameInputStrings }
  gameInputStrings=(value) { _gameInputStrings = value }
  playerInputId { _playerInputId }
  playerInputId=(value) { _playerInputId = value }

  initZeroes_PlayerGameInput() {
    _gameInputStrings = null
    _playerInputId = 0
  }
  initFields_PlayerGameInput() {
        _gameInputStrings = GameInputStrings.getInstance()
        
  }
    
    construct new(gameKeyEventList, removalGameKeyEventList, playerInputId) {
    initZeroes_PlayerGameInput()
        super(gameKeyEventList, removalGameKeyEventList)
        initFields_PlayerGameInput()
        _playerInputId = playerInputId
    }
    

    onPressGameKeyEvent(gameKeyEvent) {
        this.add(gameKeyEvent)
        this.addForRemoval(gameKeyEvent)
    }
    

    onDownGameKeyEvent(gameKeyEvent) {
        this.add(gameKeyEvent)
    }
    

    onDownKeyEvent(gameKeyEvent) {
        this.add(gameKeyEvent)
        this.addForRemoval(gameKeyEvent)
    }
    

    onDownKey(gameKeyEvent) {
        PreLogUtil.put(JR.objectString(StringMaker.new().append(CommonLabels.getInstance().START_LABEL).append(JR.objectString(gameKeyEvent))), this, _gameInputStrings.ON_DOWN_GAME_KEY)
    }
    

    onUpGameKeyEvent(gameKeyEvent) {
        this.addForRemoval(gameKeyEvent)
    }
    

    onUpKeyEvent(gameKeyEvent) {
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    getPlayerInputId() {
        return _playerInputId
    }
}

import "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "./GameInputStrings" for GameInputStrings

