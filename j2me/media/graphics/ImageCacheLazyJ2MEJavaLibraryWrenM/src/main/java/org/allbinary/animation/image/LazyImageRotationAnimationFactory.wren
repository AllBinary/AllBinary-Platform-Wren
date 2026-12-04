/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class LazyImageRotationAnimationFactory is JObject {
  layoutIndex { _layoutIndex }
  layoutIndex=(value) { _layoutIndex = value }
  animationInterfaceFactoryInterface { _animationInterfaceFactoryInterface }
  animationInterfaceFactoryInterface=(value) { _animationInterfaceFactoryInterface = value }
  scaleProperties { _scaleProperties }
  scaleProperties=(value) { _scaleProperties = value }

  initFields_LazyImageRotationAnimationFactory() {
    _layoutIndex = 0
    _animationInterfaceFactoryInterface = null
    _scaleProperties = null
        
        
        _scaleProperties = ScaleProperties.instance
  }
    

    construct new(layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface) {
    super()
    initFields_LazyImageRotationAnimationFactory()
        _layoutIndex = layoutIndex
        _animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        ImageCacheFactory.getInstance().hasAnyLazyAnimationFactories = true
        if ((_animationInterfaceFactoryInterface.animationBehaviorFactory == AnimationBehaviorFactory.getInstance())) {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
    }
    

    getInstance(instanceId) {
        if (_animationInterfaceFactoryInterface.getImage().isReady()) {
            _animationInterfaceFactoryInterface.setInitialScale(_scaleProperties)
            return _animationInterfaceFactoryInterface.getInstance(instanceId)
        } else {
            return LazyImageRotationAnimation.new(_layoutIndex, instanceId, _scaleProperties, _animationInterfaceFactoryInterface, _animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance())
        }
    }
    

    setInitialScale(scaleProperties) {
        _scaleProperties = scaleProperties
    }
}

import "../../../../org/allbinary/animation/Animation" for Animation
import "../../../../org/allbinary/animation/AnimationBehaviorFactory" for AnimationBehaviorFactory
import "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "./BaseImageAnimationFactory" for BaseImageAnimationFactory
import "./LazyImageRotationAnimation" for LazyImageRotationAnimation

