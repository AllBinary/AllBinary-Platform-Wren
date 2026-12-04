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
import "../../../../../org/allbinary/game/layer/resources/BasicGameResources" for BasicGameResources

class UnitGameResources is BasicGameResources {
    static ICON { "_icon" }
    static BUILD { "_build" }
    static DESTROY { "_destroy" }
    static ICON_BUILD {
    if (__ICON_BUILD_set == null) {
      __ICON_BUILD_set = true
      __ICON_BUILD = "_icon" + JR.str(UnitGameResources.BUILD)
    }
    return __ICON_BUILD
  }
  static ICON_BUILD=(value) {
    __ICON_BUILD_set = true
    __ICON_BUILD = value
  }
  NAME { _NAME }
  NAME=(value) { _NAME = value }
  RESOURCE_ICON_ANIMATION { _RESOURCE_ICON_ANIMATION }
  RESOURCE_ICON_ANIMATION=(value) { _RESOURCE_ICON_ANIMATION = value }
  RESOURCE_ICON_BUILD { _RESOURCE_ICON_BUILD }
  RESOURCE_ICON_BUILD=(value) { _RESOURCE_ICON_BUILD = value }
  RESOURCE_ICON { _RESOURCE_ICON }
  RESOURCE_ICON=(value) { _RESOURCE_ICON = value }
  ICON_SIZE { _ICON_SIZE }
  ICON_SIZE=(value) { _ICON_SIZE = value }

  initFields_UnitGameResources() {
    _NAME = null
    _RESOURCE_ICON_ANIMATION = null
    _RESOURCE_ICON_BUILD = null
    _RESOURCE_ICON = null
    _ICON_SIZE = null
        _NAME = StringUtil.getInstance().EMPTY_STRING
        _RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING
        _RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING
        _RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING
        _ICON_SIZE = "_64_by_64.png"
  }
    

    construct new() {
    super()
    initFields_UnitGameResources()
    }
    

    append(ROOT, sizeString) {
        super.append(ROOT, sizeString)
        var string = GameGraphicsResourceUtil.getInstance().getName()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.DESTROY)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(sizeString)
        this.RESOURCE_DESTROY = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON)
        BasicGameResources.stringBuffer.append(ROOT)
        _RESOURCE_ICON_ANIMATION = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(_ICON_SIZE)
        _RESOURCE_ICON = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON_BUILD)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(_ICON_SIZE)
        _RESOURCE_ICON_BUILD = BasicGameResources.stringBuffer.toString()
    }
    

    getString() {
        if (AndroidUtil.isAndroid()) {
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        } else {
            return super.getString()
        }
    }
}

import "../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil" for GameGraphicsResourceUtil
import "../../../../../org/allbinary/AndroidUtil" for AndroidUtil
import "../../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

