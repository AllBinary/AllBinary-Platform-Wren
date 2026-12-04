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
import "./RTSLayerLogHelper" for RTSLayerLogHelper

class RTSLayerSelectedLogHelper is RTSLayerLogHelper {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = RTSLayerSelectedLogHelper.new()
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
  positionStrings { _positionStrings }
  positionStrings=(value) { _positionStrings = value }
  TRACKTO_TURNTO { _TRACKTO_TURNTO }
  TRACKTO_TURNTO=(value) { _TRACKTO_TURNTO = value }

  initFields_RTSLayerSelectedLogHelper() {
    _logUtil = null
    _commonSeps = null
    _positionStrings = null
    _TRACKTO_TURNTO = null
        _logUtil = LogUtil.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _positionStrings = PositionStrings.getInstance()
        _TRACKTO_TURNTO = "trackTo:turnTo"
  }

  construct new() {
    super()
    initFields_RTSLayerSelectedLogHelper()
  }
    

    static getInstance() {
        return RTSLayerSelectedLogHelper.instanceC
    }
    

    setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer, pathsList) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(CommonLabels.getInstance().START)
        stringBuffer.appendint(pathsList.size())
        stringBuffer.append(" -> ")
        stringBuffer.append(StringUtil.getInstance().toString(pathsList))
        _logUtil.putF(stringBuffer.toString(), this, "selected: setClosestGeographicMapCellHistory")
    }
    

    trackTo(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(StringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition))
        stringBuffer.append(_positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(reason)
        _logUtil.putF(stringBuffer.toString(), this, "selected: trackTo")
    }
    

    turnTo(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" steering - ")
        stringBuffer.append(_positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(_commonSeps.SPACE)
        stringBuffer.append(_positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(" angle: ")
        stringBuffer.appendint(angle)
        stringBuffer.append(" movementAngle: ")
        stringBuffer.append(movementAngle.name)
        stringBuffer.append(_commonSeps.FORWARD_SLASH)
        stringBuffer.appendshort(JR.i16(movementAngle.getValue()))
        if ((angleInfo != null)) {
            var angleIncrement = angleInfo.getAngleIncrementInfo().getAngleIncrement()
            stringBuffer.append(" angleIncrement: ")
            stringBuffer.appendshort(angleIncrement)
        }
        stringBuffer.append(" Evading: ")
        stringBuffer.appendboolean(evading)
        _logUtil.putF(stringBuffer.toString(), this, _TRACKTO_TURNTO)
    }
    

    doneMoving(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0").toString(), this, _TRACKTO_TURNTO)
    }
    

    closeEnough(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough").toString(), this, _TRACKTO_TURNTO)
    }
    

    movingLeft(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft").toString(), this, _TRACKTO_TURNTO)
    }
    

    movingRight(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight").toString(), this, _TRACKTO_TURNTO)
    }
    

    movingUp(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp").toString(), this, _TRACKTO_TURNTO)
    }
    

    movingDown(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown").toString(), this, _TRACKTO_TURNTO)
    }
    

    currentMoveEnded(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString(), this, _TRACKTO_TURNTO)
    }
    

    evade(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade").toString(), this, _TRACKTO_TURNTO)
    }
    

    rotateLeft(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left").toString(), this, _TRACKTO_TURNTO)
    }
    

    rotateRight(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right").toString(), this, _TRACKTO_TURNTO)
    }
    

    handle(associatedAdvancedRTSGameLayer, movementAngle) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(_commonSeps.FORWARD_SLASH).appendshort(JR.i16(movementAngle.getValue())).toString(), this, _TRACKTO_TURNTO)
    }
    

    noRotation(associatedAdvancedRTSGameLayer) {
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate").toString(), this, _TRACKTO_TURNTO)
    }
    

    notOnPath(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
        var stringUtil = StringUtil.getInstance()
        _logUtil.putF(StringMaker.new().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps.getInstance().SPACE).appendint(JR.i32(geographicMapCellHistory.getTotalVisited())).append(CommonSeps.getInstance().SPACE).append(stringUtil.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString(pathList)).toString(), this, "turnTo")
    }
}

import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../org/allbinary/math/NamedAngle" for NamedAngle
import "../../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./PathFindingLayerInterface" for PathFindingLayerInterface

