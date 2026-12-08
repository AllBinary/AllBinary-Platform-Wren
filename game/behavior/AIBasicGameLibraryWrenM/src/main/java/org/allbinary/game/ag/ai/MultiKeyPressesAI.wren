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
// package org.allbinary.game.ag.ai

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./KeyPressesAI" for KeyPressesAI

class MultiKeyPressesAI is KeyPressesAI {
  javaClassName { "org.allbinary.game.ag.ai.MultiKeyPressesAI" }

  static AI_VISITOR { KeyPressesAI.AI_VISITOR }
  static AI_VISITOR=(v) { KeyPressesAI.AI_VISITOR = v }
  static ID { KeyPressesAI.ID }
  static ID=(v) { KeyPressesAI.ID = v }
  static AI_ID { KeyPressesAI.AI_ID }
  static AI_ID=(v) { KeyPressesAI.AI_ID = v }
  static instance { KeyPressesAI.instance }
  static instance=(v) { KeyPressesAI.instance = v }
  toggleTimeHelper { _toggleTimeHelper }
  toggleTimeHelper=(value) { _toggleTimeHelper = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }

  initZeroes_MultiKeyPressesAI() {
    _toggleTimeHelper = null
    _gameTickTimeDelayHelper = null
  }
  initFields_MultiKeyPressesAI() {
        _toggleTimeHelper = TimeDelayHelper.new(600)
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  }
    
    construct new(hashtable, ownerLayerInterface, gameInput) {
    initZeroes_MultiKeyPressesAI()
        super(hashtable, ownerLayerInterface, gameInput)
        initFields_MultiKeyPressesAI()
        this.update()
    }
    

    processAI(allBinaryLayerManager) {
    }
    

    update() {
        var gameInput = this.getGameInput()
        var keys = this.keys
        var size = keys.count
        if (this.isOn()) {
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var key = JR.intValue(keys[index])
                if ((key != -1)) {
                    gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key))
                }
                }
            }
        } else {
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var key = JR.intValue(keys[index])
                if ((key != -1)) {
                    gameInput.addForRemoval(this.gameKeyEventFactory.getInstanceForKey(this, key))
                }
                }
            }
        }
    }
    

    toggle() {
        if (_toggleTimeHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
            super.toggle()
            this.update()
        }
    }
    

    disable() {
        if (_toggleTimeHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
            super.disable()
            this.update()
        }
    }
    

    enable() {
        if (_toggleTimeHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
            super.enable()
            this.update()
        }
    }
}

import "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper

