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

class TiledLayerUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TiledLayerUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_TiledLayerUtil() {
  }

  construct new() {
    super()
    initFields_TiledLayerUtil()
  }
    

    static getInstance() {
        return TiledLayerUtil.instance
    }
    

    keepOnBorderdMapX(terrainTiledLayer, x, width, mapBorderBufferWidth) {
        var newX = x
        var maxRight = ((terrainTiledLayer.getWidth() - width) - mapBorderBufferWidth)
        if ((JR.i32(x + width) > maxRight)) {
            newX = maxRight
        }
        if ((x < mapBorderBufferWidth)) {
            newX = mapBorderBufferWidth
        }
        return newX
    }
    

    keepOnBorderdMapY(terrainTiledLayer, y, height, mapBorderBufferHeight) {
        var newY = y
        var maxBottom = ((terrainTiledLayer.getHeight() - height) - mapBorderBufferHeight)
        if ((JR.i32(y + height) > maxBottom)) {
            newY = maxBottom
        }
        if ((y < mapBorderBufferHeight)) {
            newY = mapBorderBufferHeight
        }
        return newY
    }
    

    keepOnMapX(terrainTiledLayer, x, width) {
        var newX = x
        var maxRight = (terrainTiledLayer.getWidth() - width)
        if ((x >= maxRight)) {
            newX = maxRight
        }
        if ((x < 0)) {
            newX = 0
        }
        return newX
    }
    

    keepOnMapY(terrainTiledLayer, y, height) {
        var newY = y
        var maxBottom = (terrainTiledLayer.getHeight() - height)
        if ((y >= maxBottom)) {
            newY = maxBottom
        }
        if ((y < 0)) {
            newY = 0
        }
        return newY
    }
}

import "./AllBinaryTiledLayer" for AllBinaryTiledLayer

