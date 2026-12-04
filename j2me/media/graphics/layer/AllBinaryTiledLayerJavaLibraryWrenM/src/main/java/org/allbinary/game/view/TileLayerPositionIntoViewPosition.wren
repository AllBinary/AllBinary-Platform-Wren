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

class TileLayerPositionIntoViewPosition is ViewPosition {
  tiledLayer { _tiledLayer }
  tiledLayer=(value) { _tiledLayer = value }

  initFields_TileLayerPositionIntoViewPosition() {
    _tiledLayer = null
        _tiledLayer = NullLayer.getInstance()
  }
    

    construct new() {
        super(0, 0, 0)
        initFields_TileLayerPositionIntoViewPosition()
    }
    

    getX() {
        return (super.getX() - _tiledLayer.getXP())
    }
    

    getY() {
        return (super.getY() - _tiledLayer.getYP())
    }
    

    getZ() {
        return (super.getZ() - _tiledLayer.getZP())
    }
    

    setTiledLayer(tiledLayer) {
        _tiledLayer = tiledLayer
    }
}

import "../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../org/allbinary/layer/Layer" for Layer
import "../../../../org/allbinary/layer/NullLayer" for NullLayer

