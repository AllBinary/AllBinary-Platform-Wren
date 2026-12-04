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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class RTSLayer2LogHelper is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSLayer2LogHelper.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_RTSLayer2LogHelper() {
  }

  construct new() {
    super()
    initFields_RTSLayer2LogHelper()
  }
    

    static getInstance() {
        return RTSLayer2LogHelper.instance
    }
    

    steeringUp(pathFindingLayerInterface) {
    }
    

    steeringFireOrStop(pathFindingLayerInterface) {
    }
    

    buildingAbove(pathFindingLayerInterface) {
    }
    

    buildingChaseLeft(pathFindingLayerInterface, angle) {
    }
    

    buildingChaseRight(pathFindingLayerInterface, angle) {
    }
    

    buildingDown(pathFindingLayerInterface) {
    }
    

    buildingChaseDown(pathFindingLayerInterface, angle) {
    }
    

    buildingChaseUp(pathFindingLayerInterface, angle) {
    }
    

    buildingLeft() {
    }
    

    buildingRight() {
    }
}

import "./PathFindingLayerInterface" for PathFindingLayerInterface

