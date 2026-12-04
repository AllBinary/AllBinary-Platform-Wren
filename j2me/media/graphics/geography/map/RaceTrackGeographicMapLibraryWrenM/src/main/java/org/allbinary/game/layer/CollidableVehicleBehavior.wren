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
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior" for CollidableDestroyableDamageableBehavior

class CollidableVehicleBehavior is CollidableDestroyableDamageableBehavior {
  totalImpactVelocity { _totalImpactVelocity }
  totalImpactVelocity=(value) { _totalImpactVelocity = value }
  halfImpactVelocityX { _halfImpactVelocityX }
  halfImpactVelocityX=(value) { _halfImpactVelocityX = value }
  halfImpactVelocityY { _halfImpactVelocityY }
  halfImpactVelocityY=(value) { _halfImpactVelocityY = value }

  initFields_CollidableVehicleBehavior() {
    _totalImpactVelocity = 0
    _halfImpactVelocityX = 0
    _halfImpactVelocityY = 0
        _totalImpactVelocity = 0
        _halfImpactVelocityX = 0
        _halfImpactVelocityY = 0
  }
    

    construct new(collidable) {
        super(collidable)
        initFields_CollidableVehicleBehavior()
    }
    

    collide(ownerLayer, collidableInterfaceCompositeInterface) {
        var collisionTypeFactory = CollisionTypeFactory.getInstance()
        var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if ((collisionType == collisionTypeFactory.PICKUP)) {
            var collidableDestroyableDamageableLayer = (ownerLayer)
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(collidableInterfaceCompositeInterface)
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface)
        } else {
            this.collideVehicle(ownerLayer, collidableInterfaceCompositeInterface)
        }
    }
    

    collideInterface(ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("Don't Use Interface Version It Is Slower", this)
    }
    

    collideVehicle(ownerLayer, vehiclePropertiesCompositeInterface) {
        var ownerVehicleLayerInterface = (ownerLayer)
        var ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties()
        var vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties()
        var impactVelocityX = (ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled())
        var impactVelocityY = (ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled())
        if ((impactVelocityX != 0)) {
            _halfImpactVelocityX = (JR.shr(impactVelocityX, 1))
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(_halfImpactVelocityX)
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(_halfImpactVelocityX)
        } else {
        }
        if ((impactVelocityY != 0)) {
            _halfImpactVelocityY = (JR.shr(impactVelocityY, 1))
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(_halfImpactVelocityY)
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(_halfImpactVelocityY)
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface)
        this.collideFriction(vehiclePropertiesCompositeInterface)
        _totalImpactVelocity = JR.i32(impactVelocityX + impactVelocityY)
    }
    

    collideFriction(vehiclePropertiesCompositeInterface) {
        var vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties()
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator())
    }
}

import "../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterface" for PickedUpLayerInterface
import "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../org/allbinary/game/collision/CollidableInterfaceCompositeInterface" for CollidableInterfaceCompositeInterface
import "../../../../org/allbinary/game/collision/CollisionType" for CollisionType
import "../../../../org/allbinary/game/collision/CollisionTypeFactory" for CollisionTypeFactory
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "./VehiclePropertiesCompositeInterface" for VehiclePropertiesCompositeInterface
import "./CollidableCompositeLayer" for CollidableCompositeLayer
import "./VehicleProperties" for VehicleProperties
import "./VehicleFrictionProperties" for VehicleFrictionProperties

