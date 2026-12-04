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
// package org.allbinary.game.state

import "../../../../allbinary_java" for JObject, JException, JR

class RaceGameStateFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  START_GAME_STATE { _START_GAME_STATE }
  START_GAME_STATE=(value) { _START_GAME_STATE = value }
  YELLOW_LIGHT_GAME_STATE { _YELLOW_LIGHT_GAME_STATE }
  YELLOW_LIGHT_GAME_STATE=(value) { _YELLOW_LIGHT_GAME_STATE = value }
  RED_LIGHT_GAME_STATE { _RED_LIGHT_GAME_STATE }
  RED_LIGHT_GAME_STATE=(value) { _RED_LIGHT_GAME_STATE = value }

  initFields_RaceGameStateFactory() {
    _START_GAME_STATE = null
    _YELLOW_LIGHT_GAME_STATE = null
    _RED_LIGHT_GAME_STATE = null
        _START_GAME_STATE = GameStateFactory.getInstance().createGameState("START_GAME_STATE")
        _YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE")
        _RED_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("RED_LIGHT_GAME_STATE")
  }

  construct new() {
    super()
    initFields_RaceGameStateFactory()
  }
    

    static getInstance() {
        if ((RaceGameStateFactory.instance == NullUtil.getInstance().NULL_OBJECT)) {
            RaceGameStateFactory.instance = RaceGameStateFactory.new()
        }
        return RaceGameStateFactory.instance
    }
}

import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GameStateFactory" for GameStateFactory
import "./GameState" for GameState

