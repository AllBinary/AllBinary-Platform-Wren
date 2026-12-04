/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
import "./RTSPlayerLayerInterface" for RTSPlayerLayerInterface

class AdvancedRTSPlayerLayerInterface is JObject {
    

    getAdvancedPlayerOwnedRTSLayers() {
        Fiber.abort(JR.exception("AbstractMethodError", "getAdvancedPlayerOwnedRTSLayers"))
    }
    

    isLocalPlayer() {
        Fiber.abort(JR.exception("AbstractMethodError", "isLocalPlayer"))
    }
    

    getGameType() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGameType"))
    }
    

    getDecalBasicColor() {
        Fiber.abort(JR.exception("AbstractMethodError", "getDecalBasicColor"))
    }
}

import "../../../../org/allbinary/game/GameType" for GameType
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "./AdvancedPlayerOwnedRTSLayers" for AdvancedPlayerOwnedRTSLayers

