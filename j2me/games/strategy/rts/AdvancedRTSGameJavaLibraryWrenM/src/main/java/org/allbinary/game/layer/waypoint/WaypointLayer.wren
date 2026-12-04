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
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer

class WaypointLayer is AdvancedRTSGameLayer {

  initFields_WaypointLayer() {
  }
    

    construct new(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        super([remoteInfo, parentLayer, AdvancedRTSProperties.createProperties(), groupInterface, rootName, name, Health.new(1000), NullRTSFormInputFactory.getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.new()])
        this.setCollidableInferface(CollidableWaypointBehavior.new(true))
        this.getWaypointBehavior().setWaypoint(Waypoint.new(this, AttackSound.getInstance()))
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface)
    }
    

    construct_(rtsPlayerLayerInterface) {
        this.percentCompleteP = 100
        this.initVisibility(rtsPlayerLayerInterface)
    }
    

    paint(graphics) {
        if (this.isVisible()) {
            super.paint(graphics)
        }
    }
    

    processTick(allBinaryLayerManager) {
        var jerror0 = Fiber.new {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e)
        }
    }
    

    damage(damage, damageType) {
    }
    

    getDamage(damageType) {
        return 0
    }
    

    setDestroyed(destroyed) {
        super.setDestroyed(destroyed)
        if (this.isDestroyed()) {
            WaypointCellPositionHistory.getInstance().removeLayer(this)
        }
    }
    

    getType() {
        return WaypointLayer.getStaticType()
    }
    

    static getStaticType() {
        return 4
    }
    

    isSelfUpgradeable() {
        return false
    }
}

import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../../org/allbinary/game/health/Health" for Health
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" for NullRTSFormInputFactory
import "../../../../../org/allbinary/game/layer/AdvancedRTSProperties" for AdvancedRTSProperties
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../../org/allbinary/media/audio/AttackSound" for AttackSound
import "./CollidableWaypointBehavior" for CollidableWaypointBehavior
import "./Waypoint" for Waypoint
import "./WaypointCellPositionHistory" for WaypointCellPositionHistory

