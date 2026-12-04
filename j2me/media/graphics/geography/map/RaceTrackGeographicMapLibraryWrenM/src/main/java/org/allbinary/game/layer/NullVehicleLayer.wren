/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class NullVehicleLayer is JObject {
    static NULL_VEHICLE_LAYER {
    if (__NULL_VEHICLE_LAYER_set == null) {
      __NULL_VEHICLE_LAYER_set = true
      __NULL_VEHICLE_LAYER = NullVehicleLayer.new()
    }
    return __NULL_VEHICLE_LAYER
  }
  static NULL_VEHICLE_LAYER=(value) {
    __NULL_VEHICLE_LAYER_set = true
    __NULL_VEHICLE_LAYER = value
  }

  initFields_NullVehicleLayer() {
  }

  construct new() {
    super()
    initFields_NullVehicleLayer()
  }
    

    getName() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGroupInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setPosition(x, y, z) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getHeight() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getWidth() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getHalfHeight() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getHalfWidth() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getXP() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getYP() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getZP() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getX2() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getY2() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getZ2() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isVisible() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    moveDXYZ(dx, dy, dz) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setVisible(visible) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    implmentsTickableInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    implmentsCollidableInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    implmentsGameInputInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    implmentsArtificialIntelligenceCompositeInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getType() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getVehicleProperties() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGameKeyEventList() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getSpeedBasicDecimal() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isReadyForExplosion() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getRotationAnimationInterface() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setRotationAnimationInterface(animationInterface) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isDestroyed() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    isFinish() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getFinalPosition() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    handleFinish() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGeographicMapCellPositionTracking() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    getGeographicMapCellHistoryArray() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setGeographicMapCellHistoryArray(geographicMapCellHistory) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    paint(graphics) {
    }
    

    paintThreed(graphics) {
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation
import "../../../../org/allbinary/game/identification/Group" for Group
import "../../../../org/allbinary/logic/math/BasicDecimal" for BasicDecimal
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking" for GeographicMapCellPositionTracking
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./VehicleLayerInterface" for VehicleLayerInterface
import "./VehicleProperties" for VehicleProperties

