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
// package org.allbinary.game.layer.waypoint.event

import "../../../../../../allbinary_java" for JObject, JException, JR

class WaypointEventHandlerFactory is JObject {
    static eventHandlerArray {
    if (__eventHandlerArray_set == null) {
      __eventHandlerArray_set = true
      __eventHandlerArray = [WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new()]
    }
    return __eventHandlerArray
  }
  static eventHandlerArray=(value) {
    __eventHandlerArray_set = true
    __eventHandlerArray = value
  }

  initFields_WaypointEventHandlerFactory() {
  }

  construct new() {
    super()
    initFields_WaypointEventHandlerFactory()
  }
    

    static getInstance(groupInterface) {
        var groupId = JR.i32(groupInterface.getGroupId())
        return WaypointEventHandlerFactory.eventHandlerArray[groupId]
    }
    

    static removeAll() {
        if (true) {
            var index = JR.i32(WaypointEventHandlerFactory.eventHandlerArray.count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            WaypointEventHandlerFactory.eventHandlerArray[index].removeAllListeners()
            }
        }
    }
}

import "../../../../../../org/allbinary/game/identification/Group" for Group
import "./WaypointEventHandler" for WaypointEventHandler

