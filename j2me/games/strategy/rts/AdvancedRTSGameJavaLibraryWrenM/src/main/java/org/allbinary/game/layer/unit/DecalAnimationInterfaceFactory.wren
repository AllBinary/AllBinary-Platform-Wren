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

class DecalAnimationInterfaceFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = DecalAnimationInterfaceFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_DecalAnimationInterfaceFactory() {
  }

  construct new() {
    super()
    initFields_DecalAnimationInterfaceFactory()
  }
    

    static getInstance() {
        return DecalAnimationInterfaceFactory.instance
    }
    

    getAnimationFactory(basicGameResources, basicColor) {
        var animationInterfaceFactoryInterface = null
        if ((basicColor == BasicColorFactory.getInstance().RED)) {
            animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(basicGameResources.RESOURCE)
        } else {
            animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance()
        }
        return animationInterfaceFactoryInterface
    }
}

import "../../../../../org/allbinary/game/layer/resources/BasicGameResources" for BasicGameResources
import "../../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" for FeaturedAnimationInterfaceFactoryInterfaceFactory
import "../../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory

