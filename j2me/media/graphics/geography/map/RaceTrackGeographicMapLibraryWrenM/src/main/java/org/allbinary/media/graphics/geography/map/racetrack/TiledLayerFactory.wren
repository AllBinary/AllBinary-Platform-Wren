/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR

class TiledLayerFactory is JObject {

  initFields_TiledLayerFactory() {
  }

  construct new() {
    super()
    initFields_TiledLayerFactory()
  }
    

    getInstance(raceTrackData) {
        var mapArray = raceTrackData.getMapArray()
        return TiledLayer.new(mapArray[0].count, mapArray.count, raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight())
    }
    

    getMiniInstance(raceTrackData) {
        var mapArray = raceTrackData.getMapArray()
        return TiledLayer.new(mapArray[0].count, mapArray.count, raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight())
    }
}

import "../../../../../../../javax/microedition/lcdui/game/TiledLayer" for TiledLayer
import "./RaceTrackData" for RaceTrackData

