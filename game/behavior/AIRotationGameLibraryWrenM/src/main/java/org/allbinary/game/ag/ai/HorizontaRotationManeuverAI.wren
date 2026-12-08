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
import "../../../../../org/allbinary/game/ai/BasicAI" for BasicAI

class HorizontaRotationManeuverAI is BasicAI {
  javaClassName { "org.allbinary.game.ag.ai.HorizontaRotationManeuverAI" }

  static AI_VISITOR { BasicAI.AI_VISITOR }
  static AI_VISITOR=(v) { BasicAI.AI_VISITOR = v }
  static ID { BasicAI.ID }
  static ID=(v) { BasicAI.ID = v }
  static AI_ID { BasicAI.AI_ID }
  static AI_ID=(v) { BasicAI.AI_ID = v }
  static instance { BasicAI.instance }
  static instance=(v) { BasicAI.instance = v }
  circularIndexUtil { _circularIndexUtil }
  circularIndexUtil=(value) { _circularIndexUtil = value }
  currentSpeedDivisor { _currentSpeedDivisor }
  currentSpeedDivisor=(value) { _currentSpeedDivisor = value }
  rotationAnimationInterface { _rotationAnimationInterface }
  rotationAnimationInterface=(value) { _rotationAnimationInterface = value }
  baseVelocityInterface { _baseVelocityInterface }
  baseVelocityInterface=(value) { _baseVelocityInterface = value }
  velocityInterface { _velocityInterface }
  velocityInterface=(value) { _velocityInterface = value }

  initZeroes_HorizontaRotationManeuverAI() {
    _circularIndexUtil = null
    _currentSpeedDivisor = 0
    _rotationAnimationInterface = null
    _baseVelocityInterface = null
    _velocityInterface = null
  }
  initFields_HorizontaRotationManeuverAI() {
        _circularIndexUtil = CircularIndexUtil.createInstanceAt(10, Integer.MAX_VALUE)
        _currentSpeedDivisor = 5
        
        
        
  }
    
    construct new(ownerLayerInterface, gameInput) {
    initZeroes_HorizontaRotationManeuverAI()
        super(ownerLayerInterface, gameInput)
        initFields_HorizontaRotationManeuverAI()
        var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
        _rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface()
        var velocityInterfaceCompositeInterface = this.getOwnerLayerInterface()
        _baseVelocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties()
        _velocityInterface = _baseVelocityInterface
        var rotationAnimationInterface = _rotationAnimationInterface
        var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
        rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.RIGHT_FRAME))
    }
    

    transition() {
        var rotationAnimationInterface = _rotationAnimationInterface
        var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
        var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
        rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.RIGHT_FRAME))
        var allbinaryLayer = this.getOwnerLayerInterface()
        allbinaryLayer.setPosition(allbinaryLayer.getXP(), 1, allbinaryLayer.getZP())
    }
    

    processAI(allBinaryLayerManager) {
        var rotationAnimationInterface = (_rotationAnimationInterface)
        var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
        var frame = _rotationAnimationInterface.getFrame()
        var ownerLayerInterface = this.getOwnerLayerInterface()
        if (((JR.i32(ownerLayerInterface.getXP() - ownerLayerInterface.getWidth()) <= 0) && (frame == JR.intValue(angleIncrementInfo.LEFT_FRAME)))) {
            this.reverse()
            this.drop()
        }
        var displayInfo = DisplayInfoSingleton.getInstance()
        if (((JR.i32(ownerLayerInterface.getX2() + ownerLayerInterface.getWidth()) > displayInfo.getLastWidth()) && (frame == JR.intValue(angleIncrementInfo.RIGHT_FRAME)))) {
            this.reverse()
            this.accelerate()
            this.drop()
        }
        var index = _circularIndexUtil.getIndex()
        if ((((index % _currentSpeedDivisor) == 0) && ((index % 2) == 0))) {
            super.processKeyAI(Canvas.UP)
            _velocityInterface.limitMaxXYVelocity(JR.idiv(_velocityInterface.getMaxForwardVelocity(), _currentSpeedDivisor))
        }
        _circularIndexUtil.next()
        if ((frame == JR.intValue(angleIncrementInfo.LEFT_FRAME))) {
            super.processKeyAI(Canvas.KEY_NUM0)
        } else if ((frame == JR.intValue(angleIncrementInfo.RIGHT_FRAME))) {
            super.processKeyAI(Canvas.KEY_POUND)
        }
    }
    

    reverse() {
        var rotationAnimationInterface = _rotationAnimationInterface
        var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
        var frame = _rotationAnimationInterface.getFrame()
        if ((frame == JR.intValue(angleIncrementInfo.LEFT_FRAME))) {
            var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
            rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.RIGHT_FRAME))
            _baseVelocityInterface.zero()
        } else if ((frame == JR.intValue(angleIncrementInfo.RIGHT_FRAME))) {
            var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
            rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.LEFT_FRAME))
            _baseVelocityInterface.zero()
        }
    }
    

    accelerate() {
        if ((_currentSpeedDivisor > 1)) {
            _currentSpeedDivisor = JR.i32(_currentSpeedDivisor - 1)
        }
    }
    

    drop() {
        var displayInfo = DisplayInfoSingleton.getInstance()
        var ownerLayerInterface = this.getOwnerLayerInterface()
        var y = ownerLayerInterface.getYP()
        if ((JR.i32(ownerLayerInterface.getY2() + ownerLayerInterface.getHeight()) > displayInfo.getLastHeight())) {
            y = 0
        } else {
            y = JR.i32(y + JR.i32(ownerLayerInterface.getHeight() + 1))
        }
        ownerLayerInterface.setPosition(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP())
    }
    

    getId() {
        return ArtificialIntelligence.AI_ID
    }
}

import "../../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../../org/allbinary/ai/ArtificialIntelligence" for ArtificialIntelligence
import "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../../org/allbinary/util/CircularIndexUtil" for CircularIndexUtil
import "../../../../../java/lang/Integer" for Integer

