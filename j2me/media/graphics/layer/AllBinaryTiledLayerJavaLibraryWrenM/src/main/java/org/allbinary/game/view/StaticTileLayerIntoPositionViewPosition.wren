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
// package org.allbinary.game.view

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/view/ViewPosition" for ViewPosition

class StaticTileLayerIntoPositionViewPosition is ViewPosition {
    static tiledLayer {
    if (__tiledLayer_set == null) {
      __tiledLayer_set = true
      __tiledLayer = NullLayer.getInstance()
    }
    return __tiledLayer
  }
  static tiledLayer=(value) {
    __tiledLayer_set = true
    __tiledLayer = value
  }
    static layer {
    if (__layer_set == null) {
      __layer_set = true
      __layer = AllBinaryLayer.NULL_ALLBINARY_LAYER
    }
    return __layer
  }
  static layer=(value) {
    __layer_set = true
    __layer = value
  }

  initFields_StaticTileLayerIntoPositionViewPosition() {
  }
    

    construct new() {
        super(0, 0, 0)
    }
    

    getX() {
        return (super.getX() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP())
    }
    

    getY() {
        return (super.getY() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP())
    }
    

    getZ() {
        return (super.getZ() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP())
    }
    

    static setTiledLayer(tiledLayer) {
        StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer
    }
}

import "../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/layer/Layer" for Layer
import "../../../../org/allbinary/layer/NullLayer" for NullLayer

