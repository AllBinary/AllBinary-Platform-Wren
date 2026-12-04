/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/layer/behavior/GameLayerBehavior" for GameLayerBehavior

class TopViewGameLayerBehavior is GameLayerBehavior {
  maxGravityActionIndex { _maxGravityActionIndex }
  maxGravityActionIndex=(value) { _maxGravityActionIndex = value }
  isJumpAction { _isJumpAction }
  isJumpAction=(value) { _isJumpAction = value }
  isJumpOver { _isJumpOver }
  isJumpOver=(value) { _isJumpOver = value }
  isFallingWithoutJumpAttempt { _isFallingWithoutJumpAttempt }
  isFallingWithoutJumpAttempt=(value) { _isFallingWithoutJumpAttempt = value }
  gravityActionIndex { _gravityActionIndex }
  gravityActionIndex=(value) { _gravityActionIndex = value }

  initFields_TopViewGameLayerBehavior() {
    _maxGravityActionIndex = 0
    _isJumpAction = false
    _isJumpOver = false
    _isFallingWithoutJumpAttempt = false
    _gravityActionIndex = 0
        
        _isJumpAction = true
        _isJumpOver = false
        _isFallingWithoutJumpAttempt = false
        _gravityActionIndex = 0
  }
    

    construct new(maxGravityActionIndex) {
    super()
    initFields_TopViewGameLayerBehavior()
        _maxGravityActionIndex = maxGravityActionIndex
    }
    

    gravity() {
        if ((_gravityActionIndex == 0)) {
            _gravityActionIndex = JR.i32(_gravityActionIndex + 1)
            _isFallingWithoutJumpAttempt = true
        }
    }
    

    land(velocityProperties) {
        velocityProperties.getVelocityYBasicDecimalP().setint(0)
        this.landReset()
    }
    

    landReset() {
        _gravityActionIndex = 0
        _isFallingWithoutJumpAttempt = false
        _isJumpAction = true
        _isJumpOver = false
    }
    

    up(velocityProperties, acceleration, jumpBehavior, accelerationMultiplier) {
        if (!_isJumpOver) {
            if ((_gravityActionIndex < _maxGravityActionIndex)) {
                var acceleration2 = (-acceleration.getForward() * accelerationMultiplier)
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                _gravityActionIndex = JR.i32(_gravityActionIndex + 1)
            } else {
            }
        } else {
        }
        if (_isJumpAction) {
            jumpBehavior.process()
            _isJumpAction = false
        }
    }
    

    inputFrames(velocityProperties) {
        if (((_gravityActionIndex > 0) && (velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0))) {
            _isJumpOver = true
        }
    }
}

import "../../../../../org/allbinary/game/physics/acceleration/BasicAccelerationProperties" for BasicAccelerationProperties
import "../../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "./InitialJumpBehavior" for InitialJumpBehavior

