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
// package org.allbinary.graphics.displayable.event

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface

class DisplayChangeEventListener is JObject {
    

    onDisplayChangeEvent(displayChangeEvent) {
        Fiber.abort(JR.exception("AbstractMethodError", "onDisplayChangeEvent"))
    }
}

import "./DisplayChangeEvent" for DisplayChangeEvent

