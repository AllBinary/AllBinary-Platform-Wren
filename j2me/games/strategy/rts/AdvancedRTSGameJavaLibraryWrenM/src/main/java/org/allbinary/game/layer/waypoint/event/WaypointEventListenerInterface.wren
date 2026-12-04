/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface

class WaypointEventListenerInterface is JObject {
    

    onWaypointEvent(event) {
        Fiber.abort(JR.exception("AbstractMethodError", "onWaypointEvent"))
    }
}

import "../../../../../../org/allbinary/game/layer/RTSLayerEvent" for RTSLayerEvent

