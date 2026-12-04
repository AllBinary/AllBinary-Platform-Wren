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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR
import "./WaypointRunnableLogHelper" for WaypointRunnableLogHelper

class WaypointRunnableSelectedLogHelper is WaypointRunnableLogHelper {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = WaypointRunnableSelectedLogHelper.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }

  initFields_WaypointRunnableSelectedLogHelper() {
    _logUtil = null
    _commonStrings = null
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
  }

  construct new() {
    super()
    initFields_WaypointRunnableSelectedLogHelper()
  }
    

    static getInstance() {
        return WaypointRunnableSelectedLogHelper.instanceC
    }
    

    start(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(_commonStrings.START_RUNNABLE).toString(), this, _commonStrings.RUN)
    }
    

    end(pathFindingLayerInterface) {
        _logUtil.putF(StringMaker.new().append(pathFindingLayerInterface.getName()).append(_commonStrings.END_RUNNABLE).toString(), this, _commonStrings.RUN)
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker

