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

class Unit1DecalGameResources is BasicGameResources {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_Unit1DecalGameResources() {
  }
    

    static getInstance() {
        if ((Unit1DecalGameResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            Unit1DecalGameResources.instance = Unit1DecalGameResources.new()
        }
        return Unit1DecalGameResources.instance
    }
    

    construct new() {
    super()
    initFields_Unit1DecalGameResources()
        var ROOT = "/unit_decal"
        var SMALL = "_20_by_20.png"
        var MEDIUM = SMALL
        var SIZE_FOUR = SMALL
        var SIZE_FIVE = SMALL
        var SIZE_SIX = SMALL
        var SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        super.init(ROOT, SIZE)
    }
    

    append(ROOT, sizeString) {
        super.append(ROOT, sizeString)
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
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil

