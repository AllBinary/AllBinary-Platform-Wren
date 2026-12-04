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
import "../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation

class LazyImageRotationAnimation is RotationAnimation {
    static SET_REAL_ANIMATION { "setRealAnimation" }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  layoutIndex { _layoutIndex }
  layoutIndex=(value) { _layoutIndex = value }
  instanceId { _instanceId }
  instanceId=(value) { _instanceId = value }
  animationInterfaceFactoryInterface { _animationInterfaceFactoryInterface }
  animationInterfaceFactoryInterface=(value) { _animationInterfaceFactoryInterface = value }
  NULL_INDEX_ANIMATION { _NULL_INDEX_ANIMATION }
  NULL_INDEX_ANIMATION=(value) { _NULL_INDEX_ANIMATION = value }
  animation { _animation }
  animation=(value) { _animation = value }
  scaleProperties { _scaleProperties }
  scaleProperties=(value) { _scaleProperties = value }

  initFields_LazyImageRotationAnimation() {
    _logUtil = null
    _layoutIndex = 0
    _instanceId = 0
    _animationInterfaceFactoryInterface = null
    _NULL_INDEX_ANIMATION = null
    _animation = null
    _scaleProperties = null
        _logUtil = LogUtil.getInstance()
        
        
        
        
        
        _scaleProperties = ScaleProperties.instance
  }
    

    construct new(layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior) {
        super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
        initFields_LazyImageRotationAnimation()
        _layoutIndex = layoutIndex
        _instanceId = instanceId
        _animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        var imageCache = ImageCacheFactory.getInstance()
        imageCache.add(this)
        _scaleProperties = scaleProperties
        _NULL_INDEX_ANIMATION = NullRotationAnimationFactory.getFactoryInstance().getInstance(0)
        class LazyImageRotationAnimation_ActualRotationAnimation is RotationAnimation {
  lazyImageRotationAnimation { _lazyImageRotationAnimation }
  lazyImageRotationAnimation=(value) { _lazyImageRotationAnimation = value }
  index { _index }
  index=(value) { _index = value }

  initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
    _lazyImageRotationAnimation = null
    _index = 0
                
                _index = 0
  }
            

            construct new(lazyImageRotationAnimation) {
                super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), this.animationBehavior)
                initFields_LazyImageRotationAnimation_ActualRotationAnimation()
                _lazyImageRotationAnimation = lazyImageRotationAnimation
            }
            

            setFrame(index) {
                _index = index
            }
            

            getFrame() {
                return _index
            }
            

            paintXY(graphics, x, y) {
                var jerror0 = Fiber.new {
                    ImageCacheFactory.getInstance().insertFirst(this)
                    _lazyImageRotationAnimation.animation = _lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                }.try()
                if (jerror0 != null) {
                    var e = jerror0
                    var logUtil = LogUtil.getInstance()
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                }
            }
            

            paintThreedXYZ(graphics, x, y, z) {
                var jerror1 = Fiber.new {
                    ImageCacheFactory.getInstance().insertFirst(this)
                    _lazyImageRotationAnimation.animation = _lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                }.try()
                if (jerror1 != null) {
                    var e = jerror1
                    var logUtil = LogUtil.getInstance()
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                }
            }
}

        _animation = LazyImageRotationAnimation_ActualRotationAnimation.new(this)
    }
    

    setRealAnimation() {
        var jerror2 = Fiber.new {
            var animation = _animation
            _animationInterfaceFactoryInterface.setInitialScale(_scaleProperties)
            _animation = _animationInterfaceFactoryInterface.getInstance(_instanceId)
            _animation.setState(animation)
        }.try()
        if (jerror2 != null) {
            var e = jerror2
            _logUtil.put(this.commonStrings.EXCEPTION, this, LazyImageRotationAnimation.SET_REAL_ANIMATION, e)
        }
    }
    

    setScale(scaleX, scaleY) {
        _animation.setScale(scaleX, scaleY)
    }
    

    getAnimationBehavior() {
        return _animation.getAnimationBehavior()
    }
    

    set(gl) {
        _animation.set(gl)
    }
    

    setAlpha(alpha) {
        _animation.setAlpha(alpha)
    }
    

    setDx(dx) {
        _animation.setDx(dx)
    }
    

    setDy(dy) {
        _animation.setDy(dy)
    }
    

    setMaxScale(maxScaleX, maxScaleY) {
        _animation.setMaxScale(maxScaleX, maxScaleY)
    }
    

    nextRotation() {
        var rotationAnimation = (_animation)
        rotationAnimation.nextRotation()
    }
    

    previousRotation() {
        var rotationAnimation = (_animation)
        rotationAnimation.previousRotation()
    }
    

    nextRotationX() {
        var rotationAnimation = (_animation)
        rotationAnimation.nextRotationX()
    }
    

    previousRotationX() {
        var rotationAnimation = (_animation)
        rotationAnimation.previousRotationX()
    }
    

    nextRotationZ() {
        var rotationAnimation = (_animation)
        rotationAnimation.nextRotationZ()
    }
    

    previousRotationZ() {
        var rotationAnimation = (_animation)
        rotationAnimation.previousRotationZ()
    }
    

    changeBasicColor(basicColor) {
        _animation.changeBasicColor(basicColor)
    }
    

    getBasicColorP() {
        return _animation.getBasicColorP()
    }
    

    getChangeBasicColor() {
        return _animation.getChangeBasicColor()
    }
    

    getChangeColor() {
        return _animation.getChangeColor()
    }
    

    getColor() {
        return _animation.getColor()
    }
    

    getDx() {
        return _animation.getDx()
    }
    

    getDy() {
        return _animation.getDy()
    }
    

    isThreed() {
        return _animation.isThreed()
    }
    

    nextFrame() {
        _animation.nextFrame()
    }
    

    reset() {
        _animation.reset()
    }
    

    setFrame(index) {
        _animation.setFrame(index)
    }
    

    getFrame() {
        return _animation.getFrame()
    }
    

    getAnimationSize() {
        return _animation.getAnimationSize()
    }
    

    getSize() {
        return _animation.getSize()
    }
    

    previousFrame() {
        _animation.previousFrame()
    }
    

    isLastFrame() {
        return _animation.isLastFrame()
    }
    

    setSequence(sequence) {
        _animation.setSequence(sequence)
    }
    

    getSequence() {
        return _animation.getSequence()
    }
    

    getWidth() {
        return _animation.getWidth()
    }
    

    paintXY(graphics, x, y) {
        var jerror3 = Fiber.new {
            _animation.paintXY(graphics, x, y)
        }.try()
        if (jerror3 != null) {
            var e = jerror3
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
    }
    

    paintThreedXYZ(graphics, x, y, z) {
        var jerror4 = Fiber.new {
            _animation.paintThreedXYZ(graphics, x, y, z)
        }.try()
        if (jerror4 != null) {
            var e = jerror4
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
    }
    

    toString() {
        var commonSeps = CommonSeps.getInstance()
        var image = _animationInterfaceFactoryInterface.getImage()
        return StringMaker.new().append(super.toString()).append(commonSeps.SPACE).append(image.getName()).append(commonSeps.SPACE).appendint(JR.i32(image.getWidth())).append(commonSeps.SPACE).appendint(JR.i32(image.getHeight())).toString()
    }
}

import "../../../../javax/microedition/khronos/opengles/GL" for GL
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/animation/IndexedAnimation" for IndexedAnimation
import "../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../org/allbinary/image/ImageCache" for ImageCache
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/math/AngleFactory" for AngleFactory
import "../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "../../../../org/allbinary/util/CircularIndexUtil" for CircularIndexUtil
import "./BaseImageAnimationFactory" for BaseImageAnimationFactory

class LazyImageRotationAnimation_ActualRotationAnimation is RotationAnimation {
  lazyImageRotationAnimation { _lazyImageRotationAnimation }
  lazyImageRotationAnimation=(value) { _lazyImageRotationAnimation = value }
  index { _index }
  index=(value) { _index = value }

  initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
    _lazyImageRotationAnimation = null
    _index = 0
                
                _index = 0
  }
            

            construct new(lazyImageRotationAnimation) {
                super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), this.animationBehavior)
                initFields_LazyImageRotationAnimation_ActualRotationAnimation()
                _lazyImageRotationAnimation = lazyImageRotationAnimation
            }
            

            setFrame(index) {
                _index = index
            }
            

            getFrame() {
                return _index
            }
            

            paintXY(graphics, x, y) {
                var jerror0 = Fiber.new {
                    ImageCacheFactory.getInstance().insertFirst(this)
                    _lazyImageRotationAnimation.animation = _lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                }.try()
                if (jerror0 != null) {
                    var e = jerror0
                    var logUtil = LogUtil.getInstance()
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                }
            }
            

            paintThreedXYZ(graphics, x, y, z) {
                var jerror1 = Fiber.new {
                    ImageCacheFactory.getInstance().insertFirst(this)
                    _lazyImageRotationAnimation.animation = _lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                }.try()
                if (jerror1 != null) {
                    var e = jerror1
                    var logUtil = LogUtil.getInstance()
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                }
            }
}

