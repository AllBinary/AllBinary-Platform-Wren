/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/graphics/form/item/ABCustomImageItem" for ABCustomImageItem

class LayerInterfaceFactoryImageItem is ABCustomImageItem {
  animationArray { _animationArray }
  animationArray=(value) { _animationArray = value }
  layerInterfaceFactoryInterface { _layerInterfaceFactoryInterface }
  layerInterfaceFactoryInterface=(value) { _layerInterfaceFactoryInterface = value }

  initFields_LayerInterfaceFactoryImageItem() {
    _animationArray = null
    _layerInterfaceFactoryInterface = null
        
        
  }
    

    construct new(label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface) {
        super(label, img, layout, altText, basicColor, 0)
        initFields_LayerInterfaceFactoryImageItem()
        _animationArray = animationArray
        _layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
    }
    

    getLayerInterfaceFactoryInterface() {
        return _layerInterfaceFactoryInterface
    }
    

    paintXY(graphics, x, y) {
        super.paintXY(graphics, x, y)
        if (true) {
            var index = _animationArray.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            _animationArray[index].paintXY(graphics, x, y)
            }
        }
    }
}

import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../org/allbinary/animation/Animation" for Animation
import "../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface" for LayerInterfaceFactoryInterface

