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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./TopViewCharacterBehavior" for TopViewCharacterBehavior

class PlayerTopViewCharacterBehavior is TopViewCharacterBehavior {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_PlayerTopViewCharacterBehavior() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    super()
    initFields_PlayerTopViewCharacterBehavior()
  }
    

    terrainEvent(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
        TrackingEventHandler.getInstance().fireEvent(TrackingEventCircularStaticPool.getInstance().getNextInstance(layer))
    }
    

    terrainMove(layer, geographicMapInterfaceArray, x, y) {
        var basicGeographicMapUtil = BasicGeographicMapUtil.getInstance()
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y)
    }
    

    moveIfOnScreen(layer, ax, ay) {
    }
    

    isTiledLayerMoveable(terrainTiledLayer, x, y) {
        return (((((terrainTiledLayer.getXP() + DisplayInfoSingleton.getInstance().getLastWidth()) < terrainTiledLayer.getWidth()) || (x < 0))) && (((terrainTiledLayer.getXP() > 0) || (x > 0))))
    }
}

import "../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/tracking/TrackingEventCircularStaticPool" for TrackingEventCircularStaticPool
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" for BasicGeographicMapUtil
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition

