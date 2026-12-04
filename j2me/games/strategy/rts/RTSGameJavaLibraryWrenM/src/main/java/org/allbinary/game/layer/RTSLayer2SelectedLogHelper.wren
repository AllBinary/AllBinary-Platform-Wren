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
import "./RTSLayer2LogHelper" for RTSLayer2LogHelper

class RTSLayer2SelectedLogHelper is RTSLayer2LogHelper {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = RTSLayer2SelectedLogHelper.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  TRACK_TO_FIRE_OR_MOVE { _TRACK_TO_FIRE_OR_MOVE }
  TRACK_TO_FIRE_OR_MOVE=(value) { _TRACK_TO_FIRE_OR_MOVE = value }
  BUILDING_CHASE { _BUILDING_CHASE }
  BUILDING_CHASE=(value) { _BUILDING_CHASE = value }

  initFields_RTSLayer2SelectedLogHelper() {
    _logUtil = null
    _TRACK_TO_FIRE_OR_MOVE = null
    _BUILDING_CHASE = null
        _logUtil = LogUtil.getInstance()
        _TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove"
        _BUILDING_CHASE = "buildingChase"
  }

  construct new() {
    super()
    initFields_RTSLayer2SelectedLogHelper()
  }
    

    static getInstance() {
        return RTSLayer2SelectedLogHelper.instanceC
    }
    

    steeringUp(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Up").toString(), this, _TRACK_TO_FIRE_OR_MOVE)
    }
    

    steeringFireOrStop(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop").toString(), this, _TRACK_TO_FIRE_OR_MOVE)
    }
    

    buildingAbove(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" Building Above").toString(), this, _BUILDING_CHASE)
    }
    

    buildingChaseLeft(pathFindingLayerInterface, angle) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle).toString(), this, _BUILDING_CHASE)
    }
    

    buildingChaseRight(pathFindingLayerInterface, angle) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle).toString(), this, _BUILDING_CHASE)
    }
    

    buildingDown(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" Building Below").toString(), this, _BUILDING_CHASE)
    }
    

    buildingChaseDown(pathFindingLayerInterface, angle) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle).toString(), this, _BUILDING_CHASE)
    }
    

    buildingChaseUp(pathFindingLayerInterface, angle) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle).toString(), this, _BUILDING_CHASE)
    }
    

    buildingLeft(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" Building Left").toString(), this, _BUILDING_CHASE)
    }
    

    buildingRight(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(" Building Right").toString(), this, _BUILDING_CHASE)
    }
}

import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./PathFindingLayerInterface" for PathFindingLayerInterface

