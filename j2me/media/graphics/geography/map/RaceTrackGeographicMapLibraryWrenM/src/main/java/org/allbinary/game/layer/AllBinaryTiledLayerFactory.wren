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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class AllBinaryTiledLayerFactory is JObject {

  initFields_AllBinaryTiledLayerFactory() {
  }

  construct new() {
    super()
    initFields_AllBinaryTiledLayerFactory()
  }
    

    getInstance(raceTrackInfo, raceTrackData) {
        var allbinaryTiledLayer = null
        var tiledLayer = TiledLayerFactory.new().getInstance(raceTrackData)
        allbinaryTiledLayer = AllBinaryJ2METiledLayer.new(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue())
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray())
        return allbinaryTiledLayer
    }
    

    getMiniInstance(raceTrackData) {
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var tiledLayer = TiledLayerFactory.new().getMiniInstance(raceTrackData)
        var allbinaryTiledLayer = AllBinaryJ2METiledLayer.new(smallIntegerSingletonFactory.getAt(((raceTrackData.getId().intValue() + 100) + 1)), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue())
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray())
        return allbinaryTiledLayer
    }
}

import "../../../../javax/microedition/lcdui/game/TiledLayer" for TiledLayer
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface" for AllBinaryTiledLayerFactoryInterface
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData" for RaceTrackData
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo" for RaceTrackInfo
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/TiledLayerFactory" for TiledLayerFactory
import "./AllBinaryTiledLayer" for AllBinaryTiledLayer
import "./AllBinaryJ2METiledLayer" for AllBinaryJ2METiledLayer

