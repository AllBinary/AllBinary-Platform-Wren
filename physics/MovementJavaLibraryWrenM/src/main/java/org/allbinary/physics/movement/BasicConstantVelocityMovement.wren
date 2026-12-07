/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.physics.movement

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./Movement" for Movement

class BasicConstantVelocityMovement is Movement {
  javaClassName { "org.allbinary.physics.movement.BasicConstantVelocityMovement" }

  velocityProperties { _velocityProperties }
  velocityProperties=(value) { _velocityProperties = value }
  speedBasicDecimal { _speedBasicDecimal }
  speedBasicDecimal=(value) { _speedBasicDecimal = value }
  axisMathVectorUtil { _axisMathVectorUtil }
  axisMathVectorUtil=(value) { _axisMathVectorUtil = value }

  initZeroes_BasicConstantVelocityMovement() {
    _velocityProperties = null
    _speedBasicDecimal = null
    _axisMathVectorUtil = null
  }
  initFields_BasicConstantVelocityMovement() {
        
        _speedBasicDecimal = BasicDecimal.ZERO_BIGDECIMAL
        _axisMathVectorUtil = AxisMathVectorUtil.getInstance()
  }
    
    construct new(basicDecimal, velocityProperties) {
    initZeroes_BasicConstantVelocityMovement()
        super()
        initFields_BasicConstantVelocityMovement()
        this.setSpeedBasicDecimal(basicDecimal)
        _velocityProperties = velocityProperties
    }
    

    init(speedBasicDecimal, angle, otherAngle) {
        _speedBasicDecimal = speedBasicDecimal
        var angleFactory = AngleFactory.getInstance()
        _velocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle))
    }
    

    moveOutsideRadius(layer, radius, angle, otherAngle) {
        var scaleFactorValue = _speedBasicDecimal.getScaledFactorValue()
        var xVector = JR.i32((JR.idiv(_axisMathVectorUtil.calculateX(radius, angle), scaleFactorValue)))
        var yVector = JR.i32((JR.idiv(_axisMathVectorUtil.calculateY(radius, angle), scaleFactorValue)))
        var zVector = JR.i32((JR.idiv(_axisMathVectorUtil.calculateZ(radius, otherAngle), scaleFactorValue)))
        layer.moveDXYZ(xVector, yVector, zVector)
    }
    

    process(layer) {
        layer.moveDXYZ(_velocityProperties.getVelocityXBasicDecimalP().getScaled(), _velocityProperties.getVelocityYBasicDecimalP().getScaled(), _velocityProperties.getVelocityZBasicDecimalP().getScaled())
    }
    

    toString() {
        return JR.objectString(_velocityProperties)
    }
    

    stop() {
        _velocityProperties.zero()
    }
    

    getVelocityProperties() {
        return _velocityProperties
    }
    

    setVelocityProperties(velocityProperties) {
        _velocityProperties = velocityProperties
    }
    

    setSpeedBasicDecimal(speedBasicDecimal) {
        _speedBasicDecimal = speedBasicDecimal
    }
    

    getSpeedBasicDecimal() {
        return _speedBasicDecimal
    }
}

import "../../../../org/allbinary/logic/math/BasicDecimal" for BasicDecimal
import "../../../../org/allbinary/logic/math/vector/AxisMathVectorUtil" for AxisMathVectorUtil
import "../../../../org/allbinary/math/AngleFactory" for AngleFactory

