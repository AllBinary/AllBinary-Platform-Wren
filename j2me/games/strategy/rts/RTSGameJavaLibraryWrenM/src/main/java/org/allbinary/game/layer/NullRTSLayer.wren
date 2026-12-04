/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./NullPathFindingLayer" for NullPathFindingLayer

class NullRTSLayer is NullPathFindingLayer {
    static NULL_RTS_LAYER {
    if (__NULL_RTS_LAYER_set == null) {
      __NULL_RTS_LAYER_set = true
      __NULL_RTS_LAYER = NullRTSLayer.new()
    }
    return __NULL_RTS_LAYER
  }
  static NULL_RTS_LAYER=(value) {
    __NULL_RTS_LAYER_set = true
    __NULL_RTS_LAYER = value
  }

  initFields_NullRTSLayer() {
  }

  construct new() {
    super()
    initFields_NullRTSLayer()
  }
    

    getName() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    processInput(layerManager) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    initInputProcessors() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGameNotificationHud() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCurrentScrollSelectionForm() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setCurrentScrollSelectionForm(currentScrollSelectionForm) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getBuildingScrollSelectionForm() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPlayerGameInput() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    onEvent(eventObject) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    onDestroyed(destroyedEvent) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    processTick(allBinaryLayerManager) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getCapital() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getRTSFormInput() {
        return NullRTSFormInputFactory.getInstance()
    }
    

    add(sound) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getPlayerOwnedRTSLayers() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    implmentsArtificialIntelligenceCompositeInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud" for GameNotificationHud
import "../../../../org/allbinary/game/combat/destroy/event/DestroyedEvent" for DestroyedEvent
import "../../../../org/allbinary/game/input/PlayerGameInput" for PlayerGameInput
import "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../org/allbinary/media/audio/Sound" for Sound
import "./RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "./PlayerOwnedRTSLayers" for PlayerOwnedRTSLayers

