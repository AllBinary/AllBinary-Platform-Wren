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
import "./WaypointPathRunnableBase" for WaypointPathRunnableBase

class WaypointPathRunnable is WaypointPathRunnableBase {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_WaypointPathRunnable() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }
    

    construct new() {
    super()
    initFields_WaypointPathRunnable()
    }
    

    run() {
        var jerror0 = Fiber.new {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer)
            var waypointBehavior = this.pathFindingLayer.getWaypointBehavior()
            var geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            if ((geographicMapCellPosition == null)) {
                Fiber.abort(JR.exception("Exception", "Should never be running here"))
            }
            waypointBehavior.setWaypointPathsList(this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition))
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer)
            Thread.sleep((15 + ((this.priorityP * 2))))
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
        }
    }
    

    isDone() {
        return true
    }
}

import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../java/lang/Thread" for Thread
import "./WaypointBehaviorBase" for WaypointBehaviorBase

