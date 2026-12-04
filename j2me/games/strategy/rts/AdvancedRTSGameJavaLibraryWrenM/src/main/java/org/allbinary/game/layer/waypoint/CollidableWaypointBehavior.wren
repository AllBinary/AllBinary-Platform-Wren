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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/CollidableRTSBehavior" for CollidableRTSBehavior

class CollidableWaypointBehavior is CollidableRTSBehavior {

  initFields_CollidableWaypointBehavior() {
  }
    

    construct new(collidable) {
        super(collidable)
    }
    

    isCollision(ownerLayer, collisionLayer) {
        return false
    }
    

    collide(ownerLayer, collisionLayer) {
    }
    

    isCollisionInterface(ownerLayer, collidableInterface) {
        return false
    }
    

    collideInterface(ownerLayer, collidableInterface) {
    }
}

import "../../../../../org/allbinary/game/layer/CollidableCompositeLayer" for CollidableCompositeLayer
import "../../../../../org/allbinary/game/collision/CollidableInterfaceCompositeInterface" for CollidableInterfaceCompositeInterface

