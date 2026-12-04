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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/layer/LayerInterface" for LayerInterface

class VehicleLayerInterface is JObject {
    

    getGameKeyEventList() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGameKeyEventList"))
    }
    

    getSpeedBasicDecimal() {
        Fiber.abort(JR.exception("AbstractMethodError", "getSpeedBasicDecimal"))
    }
    

    isReadyForExplosion() {
        Fiber.abort(JR.exception("AbstractMethodError", "isReadyForExplosion"))
    }
    

    getRotationAnimationInterface() {
        Fiber.abort(JR.exception("AbstractMethodError", "getRotationAnimationInterface"))
    }
    

    setRotationAnimationInterface(animationInterface) {
        Fiber.abort(JR.exception("AbstractMethodError", "setRotationAnimationInterface"))
    }
    

    isDestroyed() {
        Fiber.abort(JR.exception("AbstractMethodError", "isDestroyed"))
    }
    

    isFinish() {
        Fiber.abort(JR.exception("AbstractMethodError", "isFinish"))
    }
    

    getFinalPosition() {
        Fiber.abort(JR.exception("AbstractMethodError", "getFinalPosition"))
    }
    

    handleFinish() {
        Fiber.abort(JR.exception("AbstractMethodError", "handleFinish"))
    }
    

    getGeographicMapCellPositionTracking() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGeographicMapCellPositionTracking"))
    }
    

    getGeographicMapCellHistoryArray() {
        Fiber.abort(JR.exception("AbstractMethodError", "getGeographicMapCellHistoryArray"))
    }
    

    setGeographicMapCellHistoryArray(geographicMapCellHistory) {
        Fiber.abort(JR.exception("AbstractMethodError", "setGeographicMapCellHistoryArray"))
    }
}

import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/animation/RotationAnimation" for RotationAnimation
import "../../../../org/allbinary/logic/math/BasicDecimal" for BasicDecimal
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking" for GeographicMapCellPositionTracking
import "./VehiclePropertiesCompositeInterface" for VehiclePropertiesCompositeInterface

