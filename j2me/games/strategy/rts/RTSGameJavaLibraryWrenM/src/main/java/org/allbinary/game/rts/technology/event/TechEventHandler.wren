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
// package org.allbinary.game.rts.technology.event

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler" for BasicEventHandler

class TechEventHandler is BasicEventHandler {
    static eventHandler {
    if (__eventHandler_set == null) {
      __eventHandler_set = true
      __eventHandler = TechEventHandler.new()
    }
    return __eventHandler
  }
  static eventHandler=(value) {
    __eventHandler_set = true
    __eventHandler = value
  }

  initFields_TechEventHandler() {
  }
    

    construct new() {
    super()
    initFields_TechEventHandler()
    }
    

    static getInstance() {
        return TechEventHandler.eventHandler
    }
    

    process(eventObject, eventListenerInterface) {
        var techEventListenerInterface = (eventListenerInterface)
        techEventListenerInterface.onTechEvent(eventObject)
    }
}

import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface
import "./TechEventListenerInterface" for TechEventListenerInterface

