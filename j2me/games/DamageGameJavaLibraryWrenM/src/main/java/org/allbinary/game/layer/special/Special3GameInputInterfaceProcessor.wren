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
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./SpecialGameInputInterfaceProcessor" for SpecialGameInputInterfaceProcessor

class Special3GameInputInterfaceProcessor is SpecialGameInputInterfaceProcessor {

  initFields_Special3GameInputInterfaceProcessor() {
  }
    

    construct new(collidableDestroyableDamageableLayer) {
        super(collidableDestroyableDamageableLayer)
    }
    

    processEvent(allbinaryLayerManager, gameKeyEvent) {
        this.specialGameInputInterface.special3(allbinaryLayerManager, gameKeyEvent)
    }
}

import "../../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "./SpecialGameInputInterface" for SpecialGameInputInterface

