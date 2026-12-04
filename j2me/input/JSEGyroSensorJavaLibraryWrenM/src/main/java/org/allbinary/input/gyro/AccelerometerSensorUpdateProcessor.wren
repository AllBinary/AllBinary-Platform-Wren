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
// package org.allbinary.input.gyro

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/canvas/Processor" for Processor

class AccelerometerSensorUpdateProcessor is Processor {

  initFields_AccelerometerSensorUpdateProcessor() {
  }

  construct new() {
    super()
    initFields_AccelerometerSensorUpdateProcessor()
  }
    

    process() {
        var sensorFeatureFactory = SensorFeatureFactory.getInstance()
        if (Features.getInstance().isFeature(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(SingleKeyPressGameKeyFromMotionGestureEventListener.new())
        } else if (Features.getInstance().isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(SingleKeyPressGameKeyFromMotionGestureEventListener.new())
        } else if (Features.getInstance().isFeature(sensorFeatureFactory.NO_ORIENTATION)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance())
        } else {
            Fiber.abort(JR.exception("Exception", "Sensor Feature Not Set"))
        }
    }
}

import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" for SensorFeatureFactory
import "../../../../org/allbinary/game/input/motion/action/NoCompleteMotionGestureInputEventListener" for NoCompleteMotionGestureInputEventListener
import "../../../../org/allbinary/game/input/motion/action/SingleKeyPressGameKeyFromMotionGestureEventListener" for SingleKeyPressGameKeyFromMotionGestureEventListener
import "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" for AccelerometerSensorFactory

