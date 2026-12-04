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
import "./WaypointLogHelper" for WaypointLogHelper

class WaypointSelectedLogHelper is WaypointLogHelper {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = WaypointSelectedLogHelper.new()
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }

  initFields_WaypointSelectedLogHelper() {
    _logUtil = null
    _commonSeps = null
    _stringUtil = null
        _logUtil = LogUtil.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _stringUtil = StringUtil.getInstance()
  }

  construct new() {
    super()
    initFields_WaypointSelectedLogHelper()
  }
    

    static getInstance() {
        return WaypointSelectedLogHelper.instanceC
    }
    

    onWaypointEvent(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" onWaypointEvent: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if ((advancedRTSGameLayer.getParentLayer() != null)) {
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        }
        _logUtil.putF(stringBuffer.toString(), this, "onWaypointEvent")
    }
    

    addWaypointFromBuilding(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if ((advancedRTSGameLayer.getParentLayer() != null)) {
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        }
        _logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")
    }
    

    addWaypointFromBuildingList(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(_stringUtil.toString(list))
        _logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")
    }
    

    insertWaypoint(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" for Waypoint: ")
        _logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint")
    }
    

    insertWaypointList(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(_stringUtil.toString(list))
        _logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint")
    }
    

    setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer, pathsList) {
        var size = pathsList.size()
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(CommonLabels.getInstance().START)
        stringBuffer.appendint(size)
        stringBuffer.append(" -> ")
        stringBuffer.append(_stringUtil.toString(pathsList))
        _logUtil.putF(stringBuffer.toString(), this, "selected: setRandomGeographicMapCellHistory")
    }
    

    moveAwayFromBuilding(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building").toString(), this, "selected: moveAwayFromBuilding")
    }
    

    needToMove(associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), this, "needToMove")
    }
    

    setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null").toString(), this, "setRandomGeographicMapCellHistory")
    }
    

    setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
        if ((existingCurrentPathGeographicMapCellPosition == null)) {
            _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(_stringUtil.toString(currentPathGeographicMapCellPosition)).toString(), this, "setCurrentPathGeographicMapCellPosition")
        }
    }
    

    setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
        if ((existingNextUnvisitedPathGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition)) {
            _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(_stringUtil.toString(nextUnvisitedPathGeographicMapCellPosition)).toString(), this, "setNextUnvisitedPathGeographicMapCellPosition")
        }
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

