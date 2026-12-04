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
// package org.allbinary.input.motion.gesture.observer

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler" for BasicEventHandler

class ScrolledMotionGesturesHandler is BasicEventHandler {
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = ScrolledMotionGesturesHandler.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initFields_ScrolledMotionGesturesHandler() {
  }
    

    static getInstance() {
        return ScrolledMotionGesturesHandler.SINGLETON
    }
    

    construct new() {
    super()
    initFields_ScrolledMotionGesturesHandler()
    }
    

    process(eventObject, eventListenerInterface) {
        var baseMotionGestureEventListener = eventListenerInterface
        baseMotionGestureEventListener.onScrolledMotionGestureEvent(eventObject)
    }
}

import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface
import "./BaseMotionGestureEventListener" for BaseMotionGestureEventListener
import "./MotionGestureEvent" for MotionGestureEvent

