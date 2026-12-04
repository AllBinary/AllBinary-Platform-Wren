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
// package org.allbinary.game.layer.unit

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class UnitItemArrayFactory is JObject {
    static ITEMS {
    if (__ITEMS_set == null) {
      __ITEMS_set = true
      __ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY
    }
    return __ITEMS
  }
  static ITEMS=(value) {
    __ITEMS_set = true
    __ITEMS = value
  }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  resources { _resources }
  resources=(value) { _resources = value }

  initFields_UnitItemArrayFactory() {
    _commonSeps = null
    _basicColor = null
    _resources = null
        _commonSeps = CommonSeps.getInstance()
        _basicColor = BasicColorFactory.getInstance().WHITE
        
  }
    

    construct new(resources) {
    super()
    initFields_UnitItemArrayFactory()
        _resources = resources
    }
    

    createFlagItem(flagResources, layerInterfaceFactoryInterface) {
        var name = flagResources.NAME
        var index = JR.indexOf(name, _commonSeps.SPACE)
        if ((index >= 0)) {
            name = JR.substring(name, index)
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface)
    }
    

    createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface) {
        var IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance()
        var image = IMAGE_CACHE.getWithKey(flagResources.RESOURCE_ICON)
        var item = LayerInterfaceFactoryImageItem.new(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, _basicColor, [RTSLayerTextAnimation.new(RTSGameStrings.getInstance().DRAGGABLE, image)], layerInterfaceFactoryInterface)
        return item
    }
    

    getItems() {
        return UnitItemArrayFactory.ITEMS
    }
    

    getResources() {
        return _resources
    }
    

    indexOf(basicGameResources) {
        if (true) {
            var index = JR.i32(_resources.count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            if ((_resources[index] == basicGameResources)) {
                return index
            }
            }
        }
        return -1
    }
}

import "../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../javax/microedition/lcdui/ImageItem" for ImageItem
import "../../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../../org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem" for LayerInterfaceFactoryImageItem
import "../../../../../org/allbinary/game/layer/item/RTSLayerTextAnimation" for RTSLayerTextAnimation
import "../../../../../org/allbinary/game/layer/resources/BasicGameResources" for BasicGameResources
import "../../../../../org/allbinary/game/layer/waypoint/FlagGameResources" for FlagGameResources
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/image/GameFeatureImageCacheFactory" for GameFeatureImageCacheFactory
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/animation/Animation" for Animation
import "../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/form/item/CustomItemUtil" for CustomItemUtil
import "../../../../../org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface" for ItemArraySingletonFactoryInterface
import "../../../../../org/allbinary/image/ImageCache" for ImageCache
import "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface" for LayerInterfaceFactoryInterface

