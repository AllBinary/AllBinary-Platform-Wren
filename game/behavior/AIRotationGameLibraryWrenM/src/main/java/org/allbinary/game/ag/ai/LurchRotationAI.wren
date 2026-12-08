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

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/ag/ai/tactical/LurchAI" for LurchAI

class LurchRotationAI is LurchAI {
  javaClassName { "org.allbinary.game.ag.ai.LurchRotationAI" }

  static AI_VISITOR { LurchAI.AI_VISITOR }
  static AI_VISITOR=(v) { LurchAI.AI_VISITOR = v }
  static ID { LurchAI.ID }
  static ID=(v) { LurchAI.ID = v }
  static AI_ID { LurchAI.AI_ID }
  static AI_ID=(v) { LurchAI.AI_ID = v }
  static instance { LurchAI.instance }
  static instance=(v) { LurchAI.instance = v }
  rotationAnimationInterface { _rotationAnimationInterface }
  rotationAnimationInterface=(value) { _rotationAnimationInterface = value }

  initZeroes_LurchRotationAI() {
    _rotationAnimationInterface = null
  }
  initFields_LurchRotationAI() {
        
  }
    
    construct new(ownerLayerInterface, gameInput) {
    initZeroes_LurchRotationAI()
        super(ownerLayerInterface, gameInput)
        initFields_LurchRotationAI()
        var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
        _rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface()
        this.update()
    }
    

    reverse() {
        super.reverse()
        this.update()
    }
    

    update() {
        if ((this.currentRelativeAngle == 0)) {
            var rotationAnimationInterface = _rotationAnimationInterface
            var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
            var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
            rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.RIGHT_FRAME))
        } else if ((this.currentRelativeAngle == 180)) {
            var rotationAnimationInterface = _rotationAnimationInterface
            var angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo()
            var rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface()
            rotationAnimationInterfaceCompositeInterface.setFrame(JR.intValue(angleIncrementInfo.LEFT_FRAME))
        }
    }
}


