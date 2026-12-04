/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

class CollidableRTSBehavior is CollidableDestroyableDamageableBehavior {

  initFields_CollidableRTSBehavior() {
  }
    

    construct new(collidable) {
        super(collidable)
    }
    

    isCollision(ownerLayer, collidableInterfaceCompositeInterface) {
        var collisionTypeFactory = CollisionTypeFactory.getInstance()
        var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if ((collisionType == collisionTypeFactory.PICKUP)) {
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            return super.isCollision(ownerLayer, collidableInterfaceCompositeInterface)
        } else {
            if (((((collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP()) || (collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP())) || (collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2())) || (collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()))) {
                return false
            } else {
                return true
            }
        }
        return false
    }
    

    collide(ownerLayer, collidableInterfaceCompositeInterface) {
        var collisionTypeFactory = CollisionTypeFactory.getInstance()
        var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if ((collisionType == collisionTypeFactory.PICKUP)) {
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface)
        } else {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface)
        }
    }
    

    collideNone(ownerLayer, collidableInterface) {
    }
}

import "../../../../org/allbinary/game/collision/CollisionType" for CollisionType
import "../../../../org/allbinary/game/collision/CollisionTypeFactory" for CollisionTypeFactory
import "./CollidableCompositeLayer" for CollidableCompositeLayer

