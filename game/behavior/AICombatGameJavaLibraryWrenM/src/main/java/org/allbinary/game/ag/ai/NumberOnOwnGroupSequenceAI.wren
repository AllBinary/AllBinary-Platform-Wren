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
import "../../../../../org/allbinary/game/ag/ai/sequence/SequenceAI" for SequenceAI

class NumberOnOwnGroupSequenceAI is SequenceAI {
  javaClassName { "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI" }

  static SEQUENCE_AI { SequenceAI.SEQUENCE_AI }
  static SEQUENCE_AI=(v) { SequenceAI.SEQUENCE_AI = v }
  static AI_VISITOR { SequenceAI.AI_VISITOR }
  static AI_VISITOR=(v) { SequenceAI.AI_VISITOR = v }
  static ID { SequenceAI.ID }
  static ID=(v) { SequenceAI.ID = v }
  static AI_ID { SequenceAI.AI_ID }
  static AI_ID=(v) { SequenceAI.AI_ID = v }
  static instance { SequenceAI.instance }
  static instance=(v) { SequenceAI.instance = v }
  numberOnSameTeam { _numberOnSameTeam }
  numberOnSameTeam=(value) { _numberOnSameTeam = value }

  initZeroes_NumberOnOwnGroupSequenceAI() {
    _numberOnSameTeam = null
  }
  initFields_NumberOnOwnGroupSequenceAI() {
        
  }
    
    construct new(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
    initZeroes_NumberOnOwnGroupSequenceAI()
        super(artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        initFields_NumberOnOwnGroupSequenceAI()
        _numberOnSameTeam = numberOnSameTeam
    }
    

    processAI(allBinaryLayerManager) {
        var layerInterface = this.getOwnerLayerInterface()
        var index = this.getIndex()
        if ((_numberOnSameTeam.count > index)) {
            var size = GroupLayerManagerListener.getInstance().getGroupSizeFromInterface(layerInterface)
            if ((JR.intValue(_numberOnSameTeam[index]) > size)) {
                this.next()
            }
        }
        super.processAI(allBinaryLayerManager)
    }
}

import "../../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener

