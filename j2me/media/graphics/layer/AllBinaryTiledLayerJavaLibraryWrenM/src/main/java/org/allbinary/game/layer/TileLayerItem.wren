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
import "../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem

class TileLayerItem is ABCustomItem {
  tiledLayer { _tiledLayer }
  tiledLayer=(value) { _tiledLayer = value }

  initFields_TileLayerItem() {
    _tiledLayer = null
        
  }
    

    construct new(label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        super(label, backgroundBasicColor, foregroundBasicColor)
        initFields_TileLayerItem()
        _tiledLayer = tiledLayer
    }
    

    setOwner(owner) {
    }
    

    getMinimumWidth() {
        return _tiledLayer.getWidth()
    }
    

    getMinimumHeight() {
        return _tiledLayer.getHeight()
    }
    

    getMinContentHeight() {
        return _tiledLayer.getHeight()
    }
    

    getMinContentWidth() {
        return _tiledLayer.getWidth()
    }
    

    getPrefContentHeight(width) {
        return _tiledLayer.getHeight()
    }
    

    getPrefContentWidth(height) {
        return _tiledLayer.getWidth()
    }
    

    paintXY(graphics, x, y) {
        _tiledLayer.setPosition(x, y, _tiledLayer.getZP())
        _tiledLayer.paint(graphics)
    }
    

    paintUnselected(graphics, x, y) {
    }
    

    getLabel() {
        return super.getLabel()
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/Screen" for Screen
import "../../../../org/allbinary/graphics/form/item/ABCustomItemInterface" for ABCustomItemInterface
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "./AllBinaryTiledLayer" for AllBinaryTiledLayer

