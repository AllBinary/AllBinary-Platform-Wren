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
import "./Waypoint" for Waypoint

class WorkWaypoint is Waypoint {
    static ID {
    if (__ID_set == null) {
      __ID_set = true
      __ID = SmallIntegerSingletonFactory.getInstance().getAt(25)
    }
    return __ID
  }
  static ID=(value) {
    __ID_set = true
    __ID = value
  }

  initFields_WorkWaypoint() {
  }
    

    construct new(ownerLayer) {
        super(ownerLayer, WorkSound.getInstance())
    }
    

    visit(unitLayer) {
        if ((unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0])) {
            return
        }
        var size = this.getConnectedWaypointList().size()
        if ((size > 0)) {
            var occupyList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
            var outOfResources = true
            var geologicalGeographicMapCellPosition = null
            var geologicalResource = null
            if (true) {
                var index = occupyList.size()
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
                geologicalGeographicMapCellPosition = occupyList.get(index)
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource()
                if ((geologicalResource.getTotal() >= 1)) {
                    outOfResources = false
                    var maxResourceLoad = JR.i32(unitLayer.getMaxResourceLoad())
                    geologicalResource.remove(maxResourceLoad)
                    unitLayer.setLoad(maxResourceLoad)
                }
                }
            }
            var waypointInfoHudPaintable = this.ownerLayer.getHudPaintable()
            if ((this.ownerLayer == waypointInfoHudPaintable.getRtsLayer())) {
                waypointInfoHudPaintable.updateSelectionInfo()
            }
            if (!outOfResources) {
                var unitWaypointBehavior = unitLayer.getWaypointBehavior()
                var rtsLayer = null
                while ((this.getConnectedWaypointList().size() > 0)) {
                    rtsLayer = this.getConnectedWaypointList().get(0)
                    if (rtsLayer.isDestroyed()) {
                        this.getConnectedWaypointList().remove(rtsLayer)
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer)
                        break
                    }
                }
            }
        }
    }
    

    getType() {
        return 2
    }
}

import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition" for GeologicalGeographicMapCellPosition
import "../../../../../org/allbinary/game/layer/geological/resources/GeologicalResource" for GeologicalResource
import "../../../../../org/allbinary/game/layer/unit/UnitLayer" for UnitLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointBehavior" for UnitWaypointBehavior
import "../../../../../org/allbinary/media/audio/WorkSound" for WorkSound
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../java/lang/Integer" for Integer
import "./WaypointInfoHudPaintable" for WaypointInfoHudPaintable

