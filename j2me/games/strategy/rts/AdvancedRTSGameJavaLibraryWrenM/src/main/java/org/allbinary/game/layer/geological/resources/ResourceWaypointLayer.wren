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
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer" for WaypointLayer

class ResourceWaypointLayer is WaypointLayer {

  initFields_ResourceWaypointLayer() {
  }
    

    construct new(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        super(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    }
    

    createHudPaintable() {
        var rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance()
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(this)
        return rtsLayerHudPaintable
    }
    

    getHudPaintable() {
        var rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance()
        return rtsLayerHudPaintable
    }
}

import "../../../../../../org/allbinary/game/layer/SelectionHudPaintable" for SelectionHudPaintable
import "../../../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface" for AnimationInterfaceFactoryInterface
import "../../../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" for ProceduralAnimationInterfaceFactoryInterface
import "../../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "./GeologicalResourceInfoHudPaintableSingleton" for GeologicalResourceInfoHudPaintableSingleton
import "./GeologicalResourceInfoHudPaintable" for GeologicalResourceInfoHudPaintable

