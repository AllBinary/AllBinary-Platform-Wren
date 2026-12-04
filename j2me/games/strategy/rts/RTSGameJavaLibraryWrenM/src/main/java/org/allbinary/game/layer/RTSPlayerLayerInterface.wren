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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface" for GameNotificationHudCompositeInterface

class RTSPlayerLayerInterface is JObject {
    

    getCapital() {
        Fiber.abort(JR.exception("AbstractMethodError", "getCapital"))
    }
    

    getRTSFormInput() {
        Fiber.abort(JR.exception("AbstractMethodError", "getRTSFormInput"))
    }
    

    add(sound) {
        Fiber.abort(JR.exception("AbstractMethodError", "add"))
    }
    

    getPlayerOwnedRTSLayers() {
        Fiber.abort(JR.exception("AbstractMethodError", "getPlayerOwnedRTSLayers"))
    }
    

    implmentsArtificialIntelligenceCompositeInterface() {
        Fiber.abort(JR.exception("AbstractMethodError", "implmentsArtificialIntelligenceCompositeInterface"))
    }
}

import "../../../../org/allbinary/game/input/BuildMenuCompositeInterface" for BuildMenuCompositeInterface
import "../../../../org/allbinary/game/input/form/RTSFormInput" for RTSFormInput
import "../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface" for DestroyedEventListenerInterface
import "../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface" for PlayerGameInputCompositeInterface
import "../../../../org/allbinary/game/tick/TickableInterface" for TickableInterface
import "../../../../org/allbinary/media/audio/Sound" for Sound
import "./PathFindingLayerInterface" for PathFindingLayerInterface
import "./PlayerOwnedRTSLayers" for PlayerOwnedRTSLayers

